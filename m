From: "Bryan Honof" <bryanhonof@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/nix: format with nixfmt
Date: Thu, 16 Jan 2025 18:55:20 +0000
Message-ID: <374360.patch.f5b304874d65@nixpkgs.nixlore.dev>
In-Reply-To: <374360@nixpkgs.nixlore.dev>
References: <374360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374360/commits/f5b304874d659c197499680f1189a4625ce694a9
X-GitHub-Login: bryanhonof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/nix-remote-build.nix | 71 ++++++++++++-----------
 1 file changed, 37 insertions(+), 34 deletions(-)

diff --git a/nixos/modules/config/nix-remote-build.nix b/nixos/modules/config/nix-remote-build.nix
index fe577fbc518b..e9e0b09e8127 100644
--- a/nixos/modules/config/nix-remote-build.nix
+++ b/nixos/modules/config/nix-remote-build.nix
@@ -31,39 +31,44 @@ let
 
   buildMachinesText = concatMapStrings (
     machine:
-    ((optionalString (machine.comment != null) "# ${machine.comment}\n") + concatStringsSep " " (
-      [
-        "${optionalString (machine.protocol != null) "${machine.protocol}://"}${
-          optionalString (machine.sshUser != null) "${machine.sshUser}@"
-        }${machine.hostName}"
-        (
-          if machine.system != null then
-            machine.system
-          else if machine.systems != [ ] then
-            concatStringsSep "," machine.systems
-          else
-            "-"
-        )
-        (if machine.sshKey != null then machine.sshKey else "-")
-        (toString machine.maxJobs)
-        (toString machine.speedFactor)
-        (
-          let
-            res = (machine.supportedFeatures ++ machine.mandatoryFeatures);
-          in
-          if (res == [ ]) then "-" else (concatStringsSep "," res)
+    (
+      (optionalString (machine.comment != null) ''
+        # ${machine.comment}
+      '')
+      + concatStringsSep " " (
+        [
+          "${optionalString (machine.protocol != null) "${machine.protocol}://"}${
+            optionalString (machine.sshUser != null) "${machine.sshUser}@"
+          }${machine.hostName}"
+          (
+            if machine.system != null then
+              machine.system
+            else if machine.systems != [ ] then
+              concatStringsSep "," machine.systems
+            else
+              "-"
+          )
+          (if machine.sshKey != null then machine.sshKey else "-")
+          (toString machine.maxJobs)
+          (toString machine.speedFactor)
+          (
+            let
+              res = (machine.supportedFeatures ++ machine.mandatoryFeatures);
+            in
+            if (res == [ ]) then "-" else (concatStringsSep "," res)
+          )
+          (
+            let
+              res = machine.mandatoryFeatures;
+            in
+            if (res == [ ]) then "-" else (concatStringsSep "," machine.mandatoryFeatures)
+          )
+        ]
+        ++ optional (isNixAtLeast "2.4pre") (
+          if machine.publicHostKey != null then machine.publicHostKey else "-"
         )
-        (
-          let
-            res = machine.mandatoryFeatures;
-          in
-          if (res == [ ]) then "-" else (concatStringsSep "," machine.mandatoryFeatures)
-        )
-      ]
-      ++ optional (isNixAtLeast "2.4pre") (
-        if machine.publicHostKey != null then machine.publicHostKey else "-"
       )
-    ))
+    )
     + "\n"
   ) cfg.buildMachines;
 
@@ -256,9 +261,7 @@ in
       ];
 
     # List of machines for distributed Nix builds
-    environment.etc."nix/machines" = mkIf (cfg.buildMachines != [ ]) {
-      text = buildMachinesText;
-    };
+    environment.etc."nix/machines" = mkIf (cfg.buildMachines != [ ]) { text = buildMachinesText; };
 
     # Legacy configuration conversion.
     nix.settings = mkIf (!cfg.distributedBuilds) { builders = null; };
