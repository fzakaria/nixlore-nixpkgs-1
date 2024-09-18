From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] grim: migrate to by-name
Date: Wed, 18 Sep 2024 16:40:59 +0000
Message-ID: <342840.patch.0611a6bf49d8@nixpkgs.nixlore.dev>
In-Reply-To: <342840@nixpkgs.nixlore.dev>
References: <342840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342840/commits/0611a6bf49d86a8fc403b8704bb978752c6a2462
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grim/package.nix     | 55 ++++++++++++++++++++++++++++
 pkgs/tools/graphics/grim/default.nix | 55 ----------------------------
 pkgs/top-level/all-packages.nix      |  2 -
 3 files changed, 55 insertions(+), 57 deletions(-)
 create mode 100644 pkgs/by-name/gr/grim/package.nix
 delete mode 100644 pkgs/tools/graphics/grim/default.nix

diff --git a/pkgs/by-name/gr/grim/package.nix b/pkgs/by-name/gr/grim/package.nix
new file mode 100644
index 000000000000..caea55766d1f
--- /dev/null
+++ b/pkgs/by-name/gr/grim/package.nix
@@ -0,0 +1,55 @@
+{ lib
+, stdenv
+, fetchFromSourcehut
+, pixman
+, libpng
+, libjpeg
+, meson
+, ninja
+, pkg-config
+, scdoc
+, wayland
+, wayland-protocols
+, wayland-scanner
+}:
+
+stdenv.mkDerivation rec {
+  pname = "grim";
+  version = "1.4.1";
+
+  src = fetchFromSourcehut {
+    owner = "~emersion";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-5csJqRLNqhyeXR4dEQtnPUSwuZ8oY+BIt6AVICkm1+o=";
+  };
+
+  mesonFlags = [
+    "-Dwerror=false"
+  ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    scdoc
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    pixman
+    libpng
+    libjpeg
+    wayland
+    wayland-protocols
+  ];
+
+  meta = with lib; {
+    description = "Grab images from a Wayland compositor";
+    homepage = "https://github.com/emersion/grim";
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ ];
+    mainProgram = "grim";
+  };
+}
diff --git a/pkgs/tools/graphics/grim/default.nix b/pkgs/tools/graphics/grim/default.nix
deleted file mode 100644
index caea55766d1f..000000000000
--- a/pkgs/tools/graphics/grim/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{ lib
-, stdenv
-, fetchFromSourcehut
-, pixman
-, libpng
-, libjpeg
-, meson
-, ninja
-, pkg-config
-, scdoc
-, wayland
-, wayland-protocols
-, wayland-scanner
-}:
-
-stdenv.mkDerivation rec {
-  pname = "grim";
-  version = "1.4.1";
-
-  src = fetchFromSourcehut {
-    owner = "~emersion";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-5csJqRLNqhyeXR4dEQtnPUSwuZ8oY+BIt6AVICkm1+o=";
-  };
-
-  mesonFlags = [
-    "-Dwerror=false"
-  ];
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    scdoc
-    wayland-scanner
-  ];
-
-  buildInputs = [
-    pixman
-    libpng
-    libjpeg
-    wayland
-    wayland-protocols
-  ];
-
-  meta = with lib; {
-    description = "Grab images from a Wayland compositor";
-    homepage = "https://github.com/emersion/grim";
-    license = licenses.mit;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ ];
-    mainProgram = "grim";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 97bf23bde3e6..26f4bfd44634 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5211,8 +5211,6 @@ with pkgs;
     pythonPackages = python3Packages;
   };
 
-  grim = callPackage ../tools/graphics/grim { };
-
   grit = callPackage ../tools/misc/grit { };
 
   grobi = callPackage ../tools/X11/grobi { };
