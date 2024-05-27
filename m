From: "JohnyLPM" <johnyparreirinhamarques@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] supergfxctl-plasmoid: init at 2.0.0
Date: Mon, 27 May 2024 21:51:56 +0000
Message-ID: <315196.patch.71ecb99a5a44@nixpkgs.nixlore.dev>
In-Reply-To: <315196@nixpkgs.nixlore.dev>
References: <315196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315196/commits/71ecb99a5a44f954f55a477ebd99f11b776aee1d
X-GitHub-Login: Johny-LPM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

supergfxctl-plasmoid: removed whitespaces

supergfxctl-plasmoid: remove mainProgram, as it doesn't apply since it doesn't output a binary

supergfxctl-plasmoid: correct modules inputs to comply with new formatter

move package to appropriate location
---
 .../su/supergfxctl-plasmoid/package.nix       | 57 -------------------
 1 file changed, 57 deletions(-)

diff --git a/pkgs/by-name/su/supergfxctl-plasmoid/package.nix b/pkgs/by-name/su/supergfxctl-plasmoid/package.nix
index 42fd0f8310dd..9141881c7a62 100644
--- a/pkgs/by-name/su/supergfxctl-plasmoid/package.nix
+++ b/pkgs/by-name/su/supergfxctl-plasmoid/package.nix
@@ -2,14 +2,6 @@
 , stdenv
 , fetchFromGitLab
 , cmake
-<<<<<<< HEAD
-<<<<<<< HEAD
-=======
-, gcc
-, hicolor-icon-theme
->>>>>>> 83a2e102fc2b (move package to appropriate location)
-=======
->>>>>>> a590fd9cfbad (shave off unnecessary portions and implemented better practices)
 , kdePackages
 }:
 
@@ -19,77 +11,28 @@ stdenv.mkDerivation rec {
 
   src = fetchFromGitLab {
     owner = "jhyub";
-<<<<<<< HEAD
-<<<<<<< HEAD
     repo = "supergfxctl-plasmoid";
     rev = "refs/tags/v${version}";
     hash = "sha256-m3NmbFD9tqqCyiQgMVRNtlCZy7q+rMCsWgtds1QdOrE=";
-=======
-    repo = pname;
-    rev = "v2.0.0";
-    sha256 = "1c9s3mab6p8bbanc1b5ypb5rjl5n9ma32814ra1amdpxa1n6cwwv";
->>>>>>> 83a2e102fc2b (move package to appropriate location)
-=======
-    repo = "supergfxctl-plasmoid";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-m3NmbFD9tqqCyiQgMVRNtlCZy7q+rMCsWgtds1QdOrE=";
->>>>>>> a590fd9cfbad (shave off unnecessary portions and implemented better practices)
   };
 
   nativeBuildInputs = [
     cmake
-<<<<<<< HEAD
-<<<<<<< HEAD
-  ];
-
-  buildInputs = [
     kdePackages.wrapQtAppsHook
-    kdePackages.libplasma
-  ];
-
-  meta = {
-=======
-    kdePackages.extra-cmake-modules
-    gcc
-=======
->>>>>>> a590fd9cfbad (shave off unnecessary portions and implemented better practices)
   ];
 
   buildInputs = [
-    kdePackages.wrapQtAppsHook
     kdePackages.libplasma
   ];
 
-<<<<<<< HEAD
-  buildPhase = ''
-    cmake -DBUILD_WITH_QT6=ON ..
-    make
-  '';
-
-  meta = with lib; {
->>>>>>> 83a2e102fc2b (move package to appropriate location)
-=======
   meta = {
->>>>>>> a590fd9cfbad (shave off unnecessary portions and implemented better practices)
     description = "KDE Plasma plasmoid for supergfxctl";
     longDescription = ''
       KDE Plasma plasmoid for supergfxctl
       Built as a C++/QML Plasmoid
     '';
-<<<<<<< HEAD
-<<<<<<< HEAD
-    license = lib.licenses.mpl20;
-    homepage = "https://gitlab.com/Jhyub/supergfxctl-plasmoid";
-    maintainers = with lib.maintainers; [ johnylpm ];
-=======
-    license = licenses.mpl20;
-    homepage = "https://gitlab.com/Jhyub/supergfxctl-plasmoid";
-    maintainers = with maintainers; [ johnylpm ];
->>>>>>> 83a2e102fc2b (move package to appropriate location)
-=======
     license = lib.licenses.mpl20;
     homepage = "https://gitlab.com/Jhyub/supergfxctl-plasmoid";
     maintainers = with lib.maintainers; [ johnylpm ];
->>>>>>> a590fd9cfbad (shave off unnecessary portions and implemented better practices)
   };
 }
