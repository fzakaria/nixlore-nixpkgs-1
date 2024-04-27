From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/31] rivercarro: migrate to by-name
Date: Sat, 27 Apr 2024 17:23:10 +0000
Message-ID: <307268.patch.899b5a864e71@nixpkgs.nixlore.dev>
In-Reply-To: <307268@nixpkgs.nixlore.dev>
References: <307268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307268/commits/899b5a864e71ad8c32c2feb4b5a9aa7855fb302f
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/rivercarro/default.nix | 50 -------------------
 pkgs/by-name/ri/rivercarro/package.nix        | 50 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 51 insertions(+), 51 deletions(-)
 delete mode 100644 pkgs/applications/misc/rivercarro/default.nix
 create mode 100644 pkgs/by-name/ri/rivercarro/package.nix

diff --git a/pkgs/applications/misc/rivercarro/default.nix b/pkgs/applications/misc/rivercarro/default.nix
deleted file mode 100644
index 93a31b5dd143..000000000000
--- a/pkgs/applications/misc/rivercarro/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{ lib
-, stdenv
-, fetchFromSourcehut
-, pkg-config
-, river
-, wayland
-, wayland-protocols
-, zig
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "rivercarro";
-  version = "0.3.0";
-
-  src = fetchFromSourcehut {
-    owner = "~novakane";
-    repo = "rivercarro";
-    rev = "v${finalAttrs.version}";
-    fetchSubmodules = true;
-    hash = "sha256-lucwn9MmyVd4pynuG/ZAXnZ384wdS0gi7JN44vNQA1I=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    river
-    wayland
-    wayland-protocols
-    zig.hook
-  ];
-
-  meta = with lib; {
-    homepage = "https://git.sr.ht/~novakane/rivercarro";
-    description = "A layout generator for river Wayland compositor, fork of rivertile";
-    longDescription = ''
-      A slightly modified version of rivertile layout generator for river.
-
-      Compared to rivertile, rivercarro adds:
-      - Monocle layout, views will takes all the usable area on the screen.
-      - Gaps instead of padding around views or layout area.
-      - Modify gaps size at runtime.
-      - Smart gaps, if there is only one view, gaps will be disable.
-      - Limit the width of the usable area of the screen.
-    '';
-    changelog = "https://git.sr.ht/~novakane/rivercarro/refs/v${finalAttrs.version}";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ kraem ];
-    inherit (zig.meta) platforms;
-    mainProgram = "rivercarro";
-  };
-})
diff --git a/pkgs/by-name/ri/rivercarro/package.nix b/pkgs/by-name/ri/rivercarro/package.nix
new file mode 100644
index 000000000000..93a31b5dd143
--- /dev/null
+++ b/pkgs/by-name/ri/rivercarro/package.nix
@@ -0,0 +1,50 @@
+{ lib
+, stdenv
+, fetchFromSourcehut
+, pkg-config
+, river
+, wayland
+, wayland-protocols
+, zig
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "rivercarro";
+  version = "0.3.0";
+
+  src = fetchFromSourcehut {
+    owner = "~novakane";
+    repo = "rivercarro";
+    rev = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-lucwn9MmyVd4pynuG/ZAXnZ384wdS0gi7JN44vNQA1I=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    river
+    wayland
+    wayland-protocols
+    zig.hook
+  ];
+
+  meta = with lib; {
+    homepage = "https://git.sr.ht/~novakane/rivercarro";
+    description = "A layout generator for river Wayland compositor, fork of rivertile";
+    longDescription = ''
+      A slightly modified version of rivertile layout generator for river.
+
+      Compared to rivertile, rivercarro adds:
+      - Monocle layout, views will takes all the usable area on the screen.
+      - Gaps instead of padding around views or layout area.
+      - Modify gaps size at runtime.
+      - Smart gaps, if there is only one view, gaps will be disable.
+      - Limit the width of the usable area of the screen.
+    '';
+    changelog = "https://git.sr.ht/~novakane/rivercarro/refs/v${finalAttrs.version}";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ kraem ];
+    inherit (zig.meta) platforms;
+    mainProgram = "rivercarro";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4cb157a85f44..e4edfde1a894 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6176,7 +6176,7 @@ with pkgs;
     zig = zig_0_11;
   };
 
-  rivercarro = callPackage ../applications/misc/rivercarro {
+  rivercarro = callPackage ../by-name/ri/rivercarro/package.nix {
     zig = zig_0_11;
   };
 
