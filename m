From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sov: move to by-name
Date: Fri, 03 Nov 2023 18:07:06 +0000
Message-ID: <265289.patch.97ddf8d9419e@nixpkgs.nixlore.dev>
In-Reply-To: <265289@nixpkgs.nixlore.dev>
References: <265289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265289/commits/97ddf8d9419e2f6d3e0eb86b199ed46aebf493d7
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sov/package.nix    | 68 ++++++++++++++++++++++++++++++
 pkgs/tools/wayland/sov/default.nix | 68 ------------------------------
 pkgs/top-level/all-packages.nix    |  2 -
 3 files changed, 68 insertions(+), 70 deletions(-)
 create mode 100644 pkgs/by-name/so/sov/package.nix
 delete mode 100644 pkgs/tools/wayland/sov/default.nix

diff --git a/pkgs/by-name/so/sov/package.nix b/pkgs/by-name/so/sov/package.nix
new file mode 100644
index 000000000000..d6d9f4053123
--- /dev/null
+++ b/pkgs/by-name/so/sov/package.nix
@@ -0,0 +1,68 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, fetchpatch2
+, meson
+, ninja
+, pkg-config
+, wayland-scanner
+, freetype
+, libglvnd
+, libxkbcommon
+, wayland
+, wayland-protocols
+, gitUpdater
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sov";
+  version = "0.93";
+
+  src = fetchFromGitHub {
+    owner = "milgra";
+    repo = "sov";
+    rev = finalAttrs.version;
+    hash = "sha256-Oc25ixrl0QX0jBBMV34BPAixyBikvevXJ1JNGZymPhg=";
+  };
+
+  patches = [
+    # mark wayland-scanner as build-time dependency
+    # https://github.com/milgra/sov/pull/45
+    (fetchpatch2 {
+      url = "https://github.com/milgra/sov/commit/8677dcfc47e440157388a8f15bdda9419d84db04.patch";
+      hash = "sha256-P1k1zosHcVO7hyhD1JWbj07h7pQ7ybgDHfoufBinEys=";
+    })
+  ];
+
+  strictDeps = true;
+
+  depsBuildBuild = [
+    pkg-config
+  ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    freetype
+    libglvnd
+    libxkbcommon
+    wayland
+    wayland-protocols
+  ];
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    description = "Workspace overview app for sway";
+    homepage = "https://github.com/milgra/sov";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "sov";
+    maintainers = with lib.maintainers; [ eclairevoyant ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/tools/wayland/sov/default.nix b/pkgs/tools/wayland/sov/default.nix
deleted file mode 100644
index d6d9f4053123..000000000000
--- a/pkgs/tools/wayland/sov/default.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, fetchpatch2
-, meson
-, ninja
-, pkg-config
-, wayland-scanner
-, freetype
-, libglvnd
-, libxkbcommon
-, wayland
-, wayland-protocols
-, gitUpdater
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "sov";
-  version = "0.93";
-
-  src = fetchFromGitHub {
-    owner = "milgra";
-    repo = "sov";
-    rev = finalAttrs.version;
-    hash = "sha256-Oc25ixrl0QX0jBBMV34BPAixyBikvevXJ1JNGZymPhg=";
-  };
-
-  patches = [
-    # mark wayland-scanner as build-time dependency
-    # https://github.com/milgra/sov/pull/45
-    (fetchpatch2 {
-      url = "https://github.com/milgra/sov/commit/8677dcfc47e440157388a8f15bdda9419d84db04.patch";
-      hash = "sha256-P1k1zosHcVO7hyhD1JWbj07h7pQ7ybgDHfoufBinEys=";
-    })
-  ];
-
-  strictDeps = true;
-
-  depsBuildBuild = [
-    pkg-config
-  ];
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    wayland-scanner
-  ];
-
-  buildInputs = [
-    freetype
-    libglvnd
-    libxkbcommon
-    wayland
-    wayland-protocols
-  ];
-
-  passthru.updateScript = gitUpdater { };
-
-  meta = {
-    description = "Workspace overview app for sway";
-    homepage = "https://github.com/milgra/sov";
-    license = lib.licenses.gpl3Only;
-    mainProgram = "sov";
-    maintainers = with lib.maintainers; [ eclairevoyant ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b8667f8be2cc..36c8dd54013e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4791,8 +4791,6 @@ with pkgs;
 
   slurp = callPackage ../tools/wayland/slurp { };
 
-  sov = callPackage ../tools/wayland/sov { };
-
   swaykbdd = callPackage ../tools/wayland/swaykbdd { };
 
   swaycwd = callPackage ../tools/wayland/swaycwd { };
