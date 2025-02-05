From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] nixos/polaris: store writeable config file in StateDirectory
Date: Wed, 05 Feb 2025 15:50:37 +0000
Message-ID: <379645.patch.7032be5324d2@nixpkgs.nixlore.dev>
In-Reply-To: <379645@nixpkgs.nixlore.dev>
References: <379645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379645/commits/7032be5324d2d6c01e58f24de8b0e3e4f24ddeab
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Polaris does not try to write to it during normal startup, but during a migration from old state it tries to write to it, prompting an OS error since the store is read-only.

https://github.com/agersant/polaris/blob/5fe45aa059358677088bfaa4db90d16f3d09f37b/src/app.rs#L271
---
 nixos/modules/services/misc/polaris.nix | 61 +++++++++++++++++--------
 nixos/tests/polaris.nix                 | 22 +++++++++
 2 files changed, 63 insertions(+), 20 deletions(-)

diff --git a/nixos/modules/services/misc/polaris.nix b/nixos/modules/services/misc/polaris.nix
index 2d3ff185de78..b2df47d37023 100644
--- a/nixos/modules/services/misc/polaris.nix
+++ b/nixos/modules/services/misc/polaris.nix
@@ -49,14 +49,18 @@ in
         description = ''
           Contents for the TOML Polaris config, applied each start.
           Although poorly documented, an example may be found here:
-          [CONFIGURATION.md](https://github.com/agersant/polaris/blob/46aed8096ee9d8702b5a98e6f3b1ff5db2bfc32a/docs/CONFIGURATION.md#format)
-          [test-config.toml](https://github.com/agersant/polaris/blob/46aed8096ee9d8702b5a98e6f3b1ff5db2bfc32a/test-data/config.toml)
+          [CONFIGURATION.md](https://github.com/agersant/polaris/blob/5fe45aa059358677088bfaa4db90d16f3d09f37b/docs/CONFIGURATION.md#format)
+          [test-config.toml](https://github.com/agersant/polaris/blob/5fe45aa059358677088bfaa4db90d16f3d09f37b/test-data/config.toml)
+
+          We *merge* this config into `/var/lib/polaris/config.toml`
+          using the `*` operator in `jq`. This means toplevel attributes
+          and objects get properly merged, but `mount_dirs` and `users`
+          will be overwritten.
         '';
         example = lib.literalExpression ''
           {
-            settings.reindex_every_n_seconds = 7*24*60*60; # weekly, default is 1800
-            settings.album_art_pattern =
-              "(cover|front|folder)\.(jpeg|jpg|png|bmp|gif)";
+            reindex_every_n_seconds = 7*24*60*60; # weekly, default is 1800
+            album_art_pattern = "(cover|front|folder)\.(jpeg|jpg|png|bmp|gif)";
             mount_dirs = [
               {
                 name = "NAS";
@@ -94,24 +98,41 @@ in
         SupplementaryGroups = cfg.extraGroups;
         StateDirectory = "polaris";
         CacheDirectory = "polaris";
-        ExecStart = lib.escapeShellArgs (
-          [
-            "${cfg.package}/bin/polaris"
-            "--foreground"
-            "--port"
-            cfg.port
-            "--database"
-            "/var/lib/${StateDirectory}/db.sqlite"
-            "--data"
-            "/var/lib/${StateDirectory}/data"
-            "--cache"
-            "/var/cache/${CacheDirectory}"
-          ]
-          ++ lib.optionals (cfg.settings != { }) [
-            "--config"
+        WorkingDirectory = "%S/${StateDirectory}";
+        # This method of merging configs is "recursive" according to the jq manual, but
+        # that only goes for objects, not for arrays.
+        # This means that [[mount_dirs]] and [[users]] will be REPLACED
+        ExecStartPre = lib.mkIf (cfg.settings != { }) (
+          lib.escapeShellArgs [
+            (pkgs.writeShellScript "update-polaris-config.sh" ''
+              declare target_fname="$1"
+              declare source_fname="$2"
+              if [[ ! -s "$target_fname" ]]; then
+                mkdir -p "$(dirname "$target_fname")"
+                cp "$source_fname" "$target_fname"
+                chmod +w "$target_fname"
+              else
+                ${pkgs.yq}/bin/tomlq --in-place --toml-output '. * $source' "$target_fname" --argjson source "$(${pkgs.yq}/bin/tomlq . "$source_fname" -c)"
+              fi
+            '')
+            "%S/${StateDirectory}/config.toml"
             (settingsFormat.generate "polaris-config.toml" cfg.settings)
           ]
         );
+        ExecStart = lib.escapeShellArgs ([
+          "${cfg.package}/bin/polaris"
+          "--foreground"
+          "--port"
+          cfg.port
+          "--database"
+          "%S/${StateDirectory}/db.sqlite"
+          "--data"
+          "%S/${StateDirectory}/data"
+          "--cache"
+          "%C/${CacheDirectory}"
+          "--config"
+          "%S/${StateDirectory}/config.toml"
+        ]);
         Restart = "on-failure";
 
         # Security options:
diff --git a/nixos/tests/polaris.nix b/nixos/tests/polaris.nix
index 1124e13efc21..910b2d95bd09 100644
--- a/nixos/tests/polaris.nix
+++ b/nixos/tests/polaris.nix
@@ -38,6 +38,22 @@ import ./make-test-python.nix (
         inherit settings;
       };
 
+      systemd.services.prepopulate-polaris-config = {
+        wantedBy = [ "polaris.service" ];
+        before = [ "polaris.service" ];
+        serviceConfig.Type = "oneshot";
+        script = ''
+          mkdir -p /var/lib/private/polaris/
+          cat <<-"EOF" > /var/lib/private/polaris/config.toml
+            album_art_pattern = "nope"
+            foobar = "hello world"
+
+            [[mount_dirs]]
+            name = "i don't exist"
+            source = "/foo"
+          EOF
+        '';
+      };
     };
 
     testScript = ''
@@ -162,6 +178,12 @@ import ./make-test-python.nix (
       print(out)
       out = machine.succeed("find /var/cache/private/polaris/")
       print(out)
+      out = machine.succeed("cat /var/lib/private/polaris/config.toml")
+      print(out)
+
+      # check that foobar survived the config merge
+      data = tomllib.loads(out)
+      assert data["foobar"] == "hello world", f"{data["foobar"]=}"
     '';
   }
 )
