From: "Mariell Hoversholm" <mariell.hoversholm@grafana.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clamavfeat: configurable multiscan
Date: Fri, 01 Nov 2024 07:46:58 +0000
Message-ID: <352809.patch.4e9814c19925@nixpkgs.nixlore.dev>
In-Reply-To: <352809@nixpkgs.nixlore.dev>
References: <352809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352809/commits/4e9814c199259e966befeaa5e7261abd4049b869
X-GitHub-Login: Proximyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/clamav.nix | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/security/clamav.nix b/nixos/modules/services/security/clamav.nix
index 2b0929599723..e4965ee575fa 100644
--- a/nixos/modules/services/security/clamav.nix
+++ b/nixos/modules/services/security/clamav.nix
@@ -120,6 +120,16 @@ in
             The default includes everything I could think of that is valid for nixos. Feel free to contribute a PR to add to the default if you see something missing.
           '';
         };
+
+        multiscan = mkOption {
+          type = types.bool;
+          default = true;
+          description = ''
+            Should clamdscan run with `--multiscan`?
+            In the multiscan mode clamd will attempt to scan the directory contents in parallel using available threads.
+            This option is especially useful on multiprocessor and multi-core systems.
+          '';
+        };
       };
     };
   };
@@ -280,9 +290,13 @@ in
       after = optionals cfg.updater.enable [ "clamav-freshclam.service" ];
       wants = optionals cfg.updater.enable [ "clamav-freshclam.service" ];
 
-      serviceConfig = {
+      serviceConfig = let
+        allmatch =
+          "--allmatch ${lib.concatStringsSep " " cfg.scanner.scanDirectories}";
+        multiscan = if cfg.scanner.multiscan then "--multiscan" else "";
+      in {
         Type = "oneshot";
-        ExecStart = "${cfg.package}/bin/clamdscan --multiscan --fdpass --infected --allmatch ${lib.concatStringsSep " " cfg.scanner.scanDirectories}";
+        ExecStart = "${cfg.package}/bin/clamdscan ${multiscan} --fdpass --infected ${allmatch}";
         Slice = "system-clamav.slice";
       };
     };
