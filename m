From: "JohnyLPM" <johnyparreirinhamarques@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] supergfxctl-plasmoid: init at 2.0.0 corrections: removed whitespaces, remove mainProgram, as it doesn't apply, correct modules inputs to comply with new formatter, move package to appropriate location, shave off unnecessary portions and implemented better practices
Date: Mon, 27 May 2024 21:51:55 +0000
Message-ID: <315196.patch.87e602ff797c@nixpkgs.nixlore.dev>
In-Reply-To: <315196@nixpkgs.nixlore.dev>
References: <315196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315196/commits/87e602ff797c54b4b3a0382f9121319bfb23cb38
X-GitHub-Login: Johny-LPM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../su/supergfxctl-plasmoid/package.nix       | 57 +++++++++++++++++++
 1 file changed, 57 insertions(+)

diff --git a/pkgs/by-name/su/supergfxctl-plasmoid/package.nix b/pkgs/by-name/su/supergfxctl-plasmoid/package.nix
index 22dc43103839..42fd0f8310dd 100644
--- a/pkgs/by-name/su/supergfxctl-plasmoid/package.nix
+++ b/pkgs/by-name/su/supergfxctl-plasmoid/package.nix
@@ -2,6 +2,14 @@
 , stdenv
 , fetchFromGitLab
 , cmake
+<<<<<<< HEAD
+<<<<<<< HEAD
+=======
+, gcc
+, hicolor-icon-theme
+>>>>>>> 83a2e102fc2b (move package to appropriate location)
+=======
+>>>>>>> a590fd9cfbad (shave off unnecessary portions and implemented better practices)
 , kdePackages
 }:
 
@@ -11,13 +19,40 @@ stdenv.mkDerivation rec {
 
   src = fetchFromGitLab {
     owner = "jhyub";
+<<<<<<< HEAD
+<<<<<<< HEAD
     repo = "supergfxctl-plasmoid";
     rev = "refs/tags/v${version}";
     hash = "sha256-m3NmbFD9tqqCyiQgMVRNtlCZy7q+rMCsWgtds1QdOrE=";
+=======
+    repo = pname;
+    rev = "v2.0.0";
+    sha256 = "1c9s3mab6p8bbanc1b5ypb5rjl5n9ma32814ra1amdpxa1n6cwwv";
+>>>>>>> 83a2e102fc2b (move package to appropriate location)
+=======
+    repo = "supergfxctl-plasmoid";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-m3NmbFD9tqqCyiQgMVRNtlCZy7q+rMCsWgtds1QdOrE=";
+>>>>>>> a590fd9cfbad (shave off unnecessary portions and implemented better practices)
   };
 
   nativeBuildInputs = [
     cmake
+<<<<<<< HEAD
+<<<<<<< HEAD
+  ];
+
+  buildInputs = [
+    kdePackages.wrapQtAppsHook
+    kdePackages.libplasma
+  ];
+
+  meta = {
+=======
+    kdePackages.extra-cmake-modules
+    gcc
+=======
+>>>>>>> a590fd9cfbad (shave off unnecessary portions and implemented better practices)
   ];
 
   buildInputs = [
@@ -25,14 +60,36 @@ stdenv.mkDerivation rec {
     kdePackages.libplasma
   ];
 
+<<<<<<< HEAD
+  buildPhase = ''
+    cmake -DBUILD_WITH_QT6=ON ..
+    make
+  '';
+
+  meta = with lib; {
+>>>>>>> 83a2e102fc2b (move package to appropriate location)
+=======
   meta = {
+>>>>>>> a590fd9cfbad (shave off unnecessary portions and implemented better practices)
     description = "KDE Plasma plasmoid for supergfxctl";
     longDescription = ''
       KDE Plasma plasmoid for supergfxctl
       Built as a C++/QML Plasmoid
     '';
+<<<<<<< HEAD
+<<<<<<< HEAD
+    license = lib.licenses.mpl20;
+    homepage = "https://gitlab.com/Jhyub/supergfxctl-plasmoid";
+    maintainers = with lib.maintainers; [ johnylpm ];
+=======
+    license = licenses.mpl20;
+    homepage = "https://gitlab.com/Jhyub/supergfxctl-plasmoid";
+    maintainers = with maintainers; [ johnylpm ];
+>>>>>>> 83a2e102fc2b (move package to appropriate location)
+=======
     license = lib.licenses.mpl20;
     homepage = "https://gitlab.com/Jhyub/supergfxctl-plasmoid";
     maintainers = with lib.maintainers; [ johnylpm ];
+>>>>>>> a590fd9cfbad (shave off unnecessary portions and implemented better practices)
   };
 }
