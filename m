From: "JohnyLPM" <johnyparreirinhamarques@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] shave off unnecessary portions and implemented better practices
Date: Mon, 27 May 2024 21:51:52 +0000
Message-ID: <315196.patch.a590fd9cfbad@nixpkgs.nixlore.dev>
In-Reply-To: <315196@nixpkgs.nixlore.dev>
References: <315196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315196/commits/a590fd9cfbad0cc5f6fcb1f2edc2e15b15fcdd25
X-GitHub-Login: Johny-LPM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../su/supergfxctl-plasmoid/package.nix       | 29 ++++---------------
 1 file changed, 6 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/su/supergfxctl-plasmoid/package.nix b/pkgs/by-name/su/supergfxctl-plasmoid/package.nix
index 79433301e3d1..22dc43103839 100644
--- a/pkgs/by-name/su/supergfxctl-plasmoid/package.nix
+++ b/pkgs/by-name/su/supergfxctl-plasmoid/package.nix
@@ -2,8 +2,6 @@
 , stdenv
 , fetchFromGitLab
 , cmake
-, gcc
-, hicolor-icon-theme
 , kdePackages
 }:
 
@@ -13,43 +11,28 @@ stdenv.mkDerivation rec {
 
   src = fetchFromGitLab {
     owner = "jhyub";
-    repo = pname;
-    rev = "v2.0.0";
-    sha256 = "1c9s3mab6p8bbanc1b5ypb5rjl5n9ma32814ra1amdpxa1n6cwwv";
+    repo = "supergfxctl-plasmoid";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-m3NmbFD9tqqCyiQgMVRNtlCZy7q+rMCsWgtds1QdOrE=";
   };
 
   nativeBuildInputs = [
     cmake
-    kdePackages.extra-cmake-modules
-    gcc
   ];
 
   buildInputs = [
-    hicolor-icon-theme
     kdePackages.wrapQtAppsHook
-    kdePackages.kcoreaddons
-    kdePackages.kconfig
-    kdePackages.ki18n
-    kdePackages.kirigami
-    kdePackages.ksvg
     kdePackages.libplasma
-    kdePackages.full
-    kdePackages.frameworkintegration
   ];
 
-  buildPhase = ''
-    cmake -DBUILD_WITH_QT6=ON ..
-    make
-  '';
-
-  meta = with lib; {
+  meta = {
     description = "KDE Plasma plasmoid for supergfxctl";
     longDescription = ''
       KDE Plasma plasmoid for supergfxctl
       Built as a C++/QML Plasmoid
     '';
-    license = licenses.mpl20;
+    license = lib.licenses.mpl20;
     homepage = "https://gitlab.com/Jhyub/supergfxctl-plasmoid";
-    maintainers = with maintainers; [ johnylpm ];
+    maintainers = with lib.maintainers; [ johnylpm ];
   };
 }
