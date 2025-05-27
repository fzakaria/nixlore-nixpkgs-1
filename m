From: "Louis Opter" <louis@opter.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pkgs.writers: add writeProcessComposeConfig for `process-compose`
Date: Tue, 27 May 2025 01:25:27 +0000
Message-ID: <411275.patch.0f9ca74796e3@nixpkgs.nixlore.dev>
In-Reply-To: <411275@nixpkgs.nixlore.dev>
References: <411275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411275/commits/0f9ca74796e332633f85ef16fe6086004e022ab7
X-GitHub-Login: lopter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

process-compose gained the ability to check its config files in
[v1.64.1] which gives a raison d'être to a writer for the config. The
writer takes the config as a Nix attribute set and serializes it as
YAML^WJSON for convenience.

[v1.64.1]: https://github.com/F1bonacc1/process-compose/releases/tag/v1.64.1
---
 pkgs/build-support/writers/scripts.nix | 39 ++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
index 062a9dcf5d1a..05e39bb6b586 100644
--- a/pkgs/build-support/writers/scripts.nix
+++ b/pkgs/build-support/writers/scripts.nix
@@ -1104,6 +1104,45 @@ rec {
         gixy $out || (echo "\n\nThis can be caused by combining multiple incompatible services on the same hostname.\n\nFull merged config:\n\n"; cat $out; exit 1)
       '';
 
+  /**
+    writeProcessComposeConfig takes a process-compose config expressed as a Nix
+    attribute set, pretty prints it to a JSON file, and statically checks it
+    with `process-compose --dry-run`.
+
+    # Example
+
+    ```
+    writeProcessComposeConfig "pc-config.json" {
+      processes = {
+        sshd = {
+          command = "${pkgs.openssh}/bin/sshd -D -e -f ${sshdConfig}";
+          availability.restart = "always";
+        };
+      };
+    }
+    ```
+
+    # Note
+
+    process-compose uses YAML for its config format but JSON will be parsed
+    as YAML just fine, and is more convenient to work with in a Nix context.
+  */
+  writeProcessComposeConfig =
+    name: value:
+    pkgs.runCommand name
+      {
+        passAsFile = [ "text" ];
+        text = builtins.toJSON value;
+        nativeBuildInputs = with pkgs; [
+          jq
+          process-compose
+        ];
+      } # sh
+      ''
+        jq . < "$textPath" > "$out"
+        process-compose --config "$out" --dry-run
+      '';
+
   /**
     writePerl takes a name an attributeset with libraries and some perl sourcecode and
     returns an executable
