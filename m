From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/tests/apparmor.nix: Format
Date: Sun, 17 Nov 2024 20:16:49 +0000
Message-ID: <356796.patch.db05ce5ef75e@nixpkgs.nixlore.dev>
In-Reply-To: <356796@nixpkgs.nixlore.dev>
References: <356796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356796/commits/db05ce5ef75ef1c5496ccfafbb80cd8fa2c3e818
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/apparmor.nix | 130 +++++++++++++++++++++------------------
 1 file changed, 71 insertions(+), 59 deletions(-)

diff --git a/nixos/tests/apparmor.nix b/nixos/tests/apparmor.nix
index f75c0c72718d..e0b29b3be819 100644
--- a/nixos/tests/apparmor.nix
+++ b/nixos/tests/apparmor.nix
@@ -1,15 +1,24 @@
-import ./make-test-python.nix ({ pkgs, lib, ... } : {
-  name = "apparmor";
-  meta.maintainers = with lib.maintainers; [ julm grimmauld ];
+import ./make-test-python.nix (
+  { pkgs, lib, ... }:
+  {
+    name = "apparmor";
+    meta.maintainers = with lib.maintainers; [
+      julm
+      grimmauld
+    ];
 
-  nodes.machine =
-    { lib, pkgs, config, ... }:
-    {
-      security.apparmor.enable = lib.mkDefault true;
-    };
+    nodes.machine =
+      {
+        lib,
+        pkgs,
+        config,
+        ...
+      }:
+      {
+        security.apparmor.enable = lib.mkDefault true;
+      };
 
-  testScript =
-    ''
+    testScript = ''
       machine.wait_for_unit("multi-user.target")
 
       with subtest("AppArmor profiles are loaded"):
@@ -28,58 +37,61 @@ import ./make-test-python.nix ({ pkgs, lib, ... } : {
       with subtest("apparmorRulesFromClosure"):
           machine.succeed(
               "${pkgs.diffutils}/bin/diff -u ${pkgs.writeText "expected.rules" ''
-                  mr ${pkgs.bash}/lib/**.so*,
-                  r ${pkgs.bash},
-                  r ${pkgs.bash}/etc/**,
-                  r ${pkgs.bash}/lib/**,
-                  r ${pkgs.bash}/share/**,
-                  x ${pkgs.bash}/foo/**,
-                  mr ${pkgs.glibc}/lib/**.so*,
-                  r ${pkgs.glibc},
-                  r ${pkgs.glibc}/etc/**,
-                  r ${pkgs.glibc}/lib/**,
-                  r ${pkgs.glibc}/share/**,
-                  x ${pkgs.glibc}/foo/**,
-                  mr ${pkgs.libcap}/lib/**.so*,
-                  r ${pkgs.libcap},
-                  r ${pkgs.libcap}/etc/**,
-                  r ${pkgs.libcap}/lib/**,
-                  r ${pkgs.libcap}/share/**,
-                  x ${pkgs.libcap}/foo/**,
-                  mr ${pkgs.libcap.lib}/lib/**.so*,
-                  r ${pkgs.libcap.lib},
-                  r ${pkgs.libcap.lib}/etc/**,
-                  r ${pkgs.libcap.lib}/lib/**,
-                  r ${pkgs.libcap.lib}/share/**,
-                  x ${pkgs.libcap.lib}/foo/**,
-                  mr ${pkgs.libidn2.out}/lib/**.so*,
-                  r ${pkgs.libidn2.out},
-                  r ${pkgs.libidn2.out}/etc/**,
-                  r ${pkgs.libidn2.out}/lib/**,
-                  r ${pkgs.libidn2.out}/share/**,
-                  x ${pkgs.libidn2.out}/foo/**,
-                  mr ${pkgs.libunistring}/lib/**.so*,
-                  r ${pkgs.libunistring},
-                  r ${pkgs.libunistring}/etc/**,
-                  r ${pkgs.libunistring}/lib/**,
-                  r ${pkgs.libunistring}/share/**,
-                  x ${pkgs.libunistring}/foo/**,
-                  mr ${pkgs.glibc.libgcc}/lib/**.so*,
-                  r ${pkgs.glibc.libgcc},
-                  r ${pkgs.glibc.libgcc}/etc/**,
-                  r ${pkgs.glibc.libgcc}/lib/**,
-                  r ${pkgs.glibc.libgcc}/share/**,
-                  x ${pkgs.glibc.libgcc}/foo/**,
-              ''} ${pkgs.runCommand "actual.rules" { preferLocalBuild = true; } ''
+                mr ${pkgs.bash}/lib/**.so*,
+                r ${pkgs.bash},
+                r ${pkgs.bash}/etc/**,
+                r ${pkgs.bash}/lib/**,
+                r ${pkgs.bash}/share/**,
+                x ${pkgs.bash}/foo/**,
+                mr ${pkgs.glibc}/lib/**.so*,
+                r ${pkgs.glibc},
+                r ${pkgs.glibc}/etc/**,
+                r ${pkgs.glibc}/lib/**,
+                r ${pkgs.glibc}/share/**,
+                x ${pkgs.glibc}/foo/**,
+                mr ${pkgs.libcap}/lib/**.so*,
+                r ${pkgs.libcap},
+                r ${pkgs.libcap}/etc/**,
+                r ${pkgs.libcap}/lib/**,
+                r ${pkgs.libcap}/share/**,
+                x ${pkgs.libcap}/foo/**,
+                mr ${pkgs.libcap.lib}/lib/**.so*,
+                r ${pkgs.libcap.lib},
+                r ${pkgs.libcap.lib}/etc/**,
+                r ${pkgs.libcap.lib}/lib/**,
+                r ${pkgs.libcap.lib}/share/**,
+                x ${pkgs.libcap.lib}/foo/**,
+                mr ${pkgs.libidn2.out}/lib/**.so*,
+                r ${pkgs.libidn2.out},
+                r ${pkgs.libidn2.out}/etc/**,
+                r ${pkgs.libidn2.out}/lib/**,
+                r ${pkgs.libidn2.out}/share/**,
+                x ${pkgs.libidn2.out}/foo/**,
+                mr ${pkgs.libunistring}/lib/**.so*,
+                r ${pkgs.libunistring},
+                r ${pkgs.libunistring}/etc/**,
+                r ${pkgs.libunistring}/lib/**,
+                r ${pkgs.libunistring}/share/**,
+                x ${pkgs.libunistring}/foo/**,
+                mr ${pkgs.glibc.libgcc}/lib/**.so*,
+                r ${pkgs.glibc.libgcc},
+                r ${pkgs.glibc.libgcc}/etc/**,
+                r ${pkgs.glibc.libgcc}/lib/**,
+                r ${pkgs.glibc.libgcc}/share/**,
+                x ${pkgs.glibc.libgcc}/foo/**,
+              ''} ${
+                pkgs.runCommand "actual.rules" { preferLocalBuild = true; } ''
                   ${pkgs.gnused}/bin/sed -e 's:^[^ ]* ${builtins.storeDir}/[^,/-]*-\([^/,]*\):\1 \0:' ${
-                      pkgs.apparmorRulesFromClosure {
-                        name = "ping";
-                        additionalRules = ["x $path/foo/**"];
-                      } [ pkgs.libcap ]
+                    pkgs.apparmorRulesFromClosure {
+                      name = "ping";
+                      additionalRules = [ "x $path/foo/**" ];
+                    } [ pkgs.libcap ]
                   } |
                   ${pkgs.coreutils}/bin/sort -n -k1 |
                   ${pkgs.gnused}/bin/sed -e 's:^[^ ]* ::' >$out
-              ''}"
+                ''
+              }"
           )
     '';
-})
+  }
+)
