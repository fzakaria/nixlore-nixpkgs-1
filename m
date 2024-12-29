From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qhexedit2: switch to versionCheckHook
Date: Sun, 29 Dec 2024 03:57:14 +0000
Message-ID: <368990.patch.3d7ba3d92a9b@nixpkgs.nixlore.dev>
In-Reply-To: <368990@nixpkgs.nixlore.dev>
References: <368990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368990/commits/3d7ba3d92a9b8b1b9d5c5c03a9e631e5dabf63b9
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qh/qhexedit2/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/qh/qhexedit2/package.nix b/pkgs/by-name/qh/qhexedit2/package.nix
index d8fb0aff0afb..3427fdf99b85 100644
--- a/pkgs/by-name/qh/qhexedit2/package.nix
+++ b/pkgs/by-name/qh/qhexedit2/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   qt6,
   nix-update-script,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -34,6 +35,12 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.qtwayland
   ];
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+  versionCheckProgram = "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}";
+
   qmakeFlags = [
     "./example/qhexedit.pro"
   ];
@@ -48,11 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru = {
-    updateScript = nix-update-script { };
-    # I would use testers.testVersion except for some reason it fails, even with my patches that add a --version flag
-    # TODO: Debug why testVersion reports a non-zero status code in the nix sandbox
-  };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Hex Editor for Qt";
