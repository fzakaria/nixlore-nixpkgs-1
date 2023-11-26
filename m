From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/18] jetring: convert to installManPage
Date: Sun, 26 Nov 2023 10:24:22 +0000
Message-ID: <270095.patch.0b470ec47833@nixpkgs.nixlore.dev>
In-Reply-To: <270095@nixpkgs.nixlore.dev>
References: <270095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270095/commits/0b470ec47833d25a07f38924074202829100573c
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jetring/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/je/jetring/package.nix b/pkgs/by-name/je/jetring/package.nix
index 6e01f75934f6..29967929433f 100644
--- a/pkgs/by-name/je/jetring/package.nix
+++ b/pkgs/by-name/je/jetring/package.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenvNoCC
 , fetchFromGitLab
+, installShellFiles
 , gnupg
 , perl
 , jetring
@@ -18,6 +19,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-IXm0N5HAzm+o5ipULYQQo+VmQ9MbIrwZ+xRD9O6q43A=";
   };
 
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
   buildInputs = [
     gnupg
     perl
@@ -35,9 +40,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     mkdir -p $out/bin/
     mv "''${PROGS[@]}" $out/bin/
 
-    mkdir -p $out/man/man{1,7}
-    mv *.1 $out/man/man1
-    mv *.7 $out/man/man7
+    installManPage *.1 *.7
 
     runHook postInstall
   '';
