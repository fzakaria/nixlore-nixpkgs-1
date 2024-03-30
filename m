From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos-container: avoid `substituteAll`
Date: Sat, 30 Mar 2024 21:06:04 +0000
Message-ID: <300322.patch.c89f4ad801c0@nixpkgs.nixlore.dev>
In-Reply-To: <300322@nixpkgs.nixlore.dev>
References: <300322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300322/commits/c89f4ad801c027bc641b3ac1a820f04bcd2255a9
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nixos-container/default.nix               | 58 ++++++++++---------
 1 file changed, 32 insertions(+), 26 deletions(-)

diff --git a/pkgs/tools/virtualization/nixos-container/default.nix b/pkgs/tools/virtualization/nixos-container/default.nix
index e8b2f1dc88e5..128d34a00691 100644
--- a/pkgs/tools/virtualization/nixos-container/default.nix
+++ b/pkgs/tools/virtualization/nixos-container/default.nix
@@ -1,39 +1,45 @@
-{ substituteAll
+{ substitute
 , perl
 , shadow
 , util-linux
+, runtimeShell
 , configurationDirectory ? "/etc/nixos-containers"
 , stateDirectory ? "/var/lib/nixos-containers"
 , nixosTests
 }:
 
-substituteAll {
-    name = "nixos-container";
-    dir = "bin";
-    isExecutable = true;
-    src = ./nixos-container.pl;
-    perl = perl.withPackages (p: [ p.FileSlurp ]);
-    su = "${shadow.su}/bin/su";
-    utillinux = util-linux;
+substitute {
+  name = "nixos-container";
+  dir = "bin";
+  isExecutable = true;
+  src = ./nixos-container.pl;
 
-    inherit configurationDirectory stateDirectory;
+  substitutions = [
+    "--subst-var-by" "configurationDirectory" configurationDirectory
+    "--subst-var-by" "perl" (perl.withPackages (p: [ p.FileSlurp ]))
+    "--subst-var-by" "stateDirectory" stateDirectory
+    "--subst-var-by" "su" "${shadow.su}/bin/su"
+    "--subst-var-by" "utillinux" util-linux
+    "--subst-var-by" "shell" runtimeShell
+  ];
 
-    passthru = {
-      tests = {
-        inherit (nixosTests)
-          containers-imperative
-          containers-ip
-          containers-tmpfs
-          containers-ephemeral
-          containers-unified-hierarchy
-          ;
-      };
+  passthru = {
+    tests = {
+      inherit (nixosTests)
+        containers-imperative
+        containers-ip
+        containers-tmpfs
+        containers-ephemeral
+        containers-unified-hierarchy
+        ;
     };
+  };
 
-    postInstall = ''
-      t=$out/share/bash-completion/completions
-      mkdir -p $t
-      cp ${./nixos-container-completion.sh} $t/nixos-container
-    '';
-    meta.mainProgram = "nixos-container";
+  postInstall = ''
+    t=$out/share/bash-completion/completions
+    mkdir -p $t
+    cp ${./nixos-container-completion.sh} $t/nixos-container
+  '';
+
+  meta.mainProgram = "nixos-container";
 }
