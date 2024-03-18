From: "Ilya Epifanov" <mail@ilya.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] onagre: moved to pkgs/by-name
Date: Mon, 18 Mar 2024 08:40:18 +0000
Message-ID: <296846.patch.7321c7cb6f86@nixpkgs.nixlore.dev>
In-Reply-To: <296846@nixpkgs.nixlore.dev>
References: <296846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296846/commits/7321c7cb6f8631dc2ab7e17cf94e028f347b064a
X-GitHub-Login: ilya-epifanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/onagre/default.nix | 58 -----------------------
 pkgs/by-name/on/onagre/package.nix        | 58 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 -
 3 files changed, 58 insertions(+), 60 deletions(-)
 delete mode 100644 pkgs/applications/misc/onagre/default.nix
 create mode 100644 pkgs/by-name/on/onagre/package.nix

diff --git a/pkgs/applications/misc/onagre/default.nix b/pkgs/applications/misc/onagre/default.nix
deleted file mode 100644
index 2943e8f03294..000000000000
--- a/pkgs/applications/misc/onagre/default.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{ lib
-, fetchFromGitHub
-, makeWrapper
-, rustPlatform
-, cmake
-, pkgconf
-, freetype
-, expat
-, wayland
-, xorg
-, libxkbcommon
-, pop-launcher
-, vulkan-loader
-, libGL
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "onagre";
-  version = "1.1.0";
-
-  src = fetchFromGitHub {
-    owner = "onagre-launcher";
-    repo = "onagre";
-    rev = "1.1.0";
-    hash = "sha256-ASeLvgj2RyhsZQtkUTYeA7jWyhbLg8yl6HbN2A/Sl2M=";
-  };
-
-  cargoHash = "sha256-17Hw3jtisOXwARpp0jB0hrNax7nzMWS0kCE3ZAruBj8=";
-
-  nativeBuildInputs = [ makeWrapper cmake pkgconf ];
-  buildInputs = [
-    expat
-    freetype
-    xorg.libX11
-    xorg.libXcursor
-    xorg.libXi
-    xorg.libXrandr
-  ];
-
-  postFixup = let
-    rpath = lib.makeLibraryPath [ libGL vulkan-loader wayland libxkbcommon ];
-  in ''
-    patchelf --set-rpath ${rpath} $out/bin/onagre
-    wrapProgram $out/bin/onagre \
-      --prefix PATH ':' ${lib.makeBinPath [
-        pop-launcher
-      ]}
-  '';
-
-  meta = with lib; {
-    description = "A general purpose application launcher for X and wayland inspired by rofi/wofi and alfred";
-    homepage = "https://github.com/onagre-launcher/onagre";
-    license = licenses.mit;
-    maintainers = [ maintainers.jfvillablanca maintainers.ilya-epifanov ];
-    platforms = platforms.linux;
-    mainProgram = "onagre";
-  };
-}
diff --git a/pkgs/by-name/on/onagre/package.nix b/pkgs/by-name/on/onagre/package.nix
new file mode 100644
index 000000000000..2943e8f03294
--- /dev/null
+++ b/pkgs/by-name/on/onagre/package.nix
@@ -0,0 +1,58 @@
+{ lib
+, fetchFromGitHub
+, makeWrapper
+, rustPlatform
+, cmake
+, pkgconf
+, freetype
+, expat
+, wayland
+, xorg
+, libxkbcommon
+, pop-launcher
+, vulkan-loader
+, libGL
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "onagre";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "onagre-launcher";
+    repo = "onagre";
+    rev = "1.1.0";
+    hash = "sha256-ASeLvgj2RyhsZQtkUTYeA7jWyhbLg8yl6HbN2A/Sl2M=";
+  };
+
+  cargoHash = "sha256-17Hw3jtisOXwARpp0jB0hrNax7nzMWS0kCE3ZAruBj8=";
+
+  nativeBuildInputs = [ makeWrapper cmake pkgconf ];
+  buildInputs = [
+    expat
+    freetype
+    xorg.libX11
+    xorg.libXcursor
+    xorg.libXi
+    xorg.libXrandr
+  ];
+
+  postFixup = let
+    rpath = lib.makeLibraryPath [ libGL vulkan-loader wayland libxkbcommon ];
+  in ''
+    patchelf --set-rpath ${rpath} $out/bin/onagre
+    wrapProgram $out/bin/onagre \
+      --prefix PATH ':' ${lib.makeBinPath [
+        pop-launcher
+      ]}
+  '';
+
+  meta = with lib; {
+    description = "A general purpose application launcher for X and wayland inspired by rofi/wofi and alfred";
+    homepage = "https://github.com/onagre-launcher/onagre";
+    license = licenses.mit;
+    maintainers = [ maintainers.jfvillablanca maintainers.ilya-epifanov ];
+    platforms = platforms.linux;
+    mainProgram = "onagre";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3a7ac2e632a9..550fd6f52aa4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26045,8 +26045,6 @@ with pkgs;
 
   olaris-server = callPackage ../servers/olaris { };
 
-  onagre = callPackage ../applications/misc/onagre { };
-
   onlyoffice-documentserver = callPackage ../servers/onlyoffice-documentserver { };
 
   outline = callPackage ../servers/web-apps/outline (lib.fix (super: {
