From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] xosview: migrate to by-name
Date: Fri, 03 Nov 2023 21:19:43 +0000
Message-ID: <265313.patch.974e884cf82c@nixpkgs.nixlore.dev>
In-Reply-To: <265313@nixpkgs.nixlore.dev>
References: <265313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265313/commits/974e884cf82c4dde85912891643119460105bb4b
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xo/xosview/package.nix | 39 +++++++++++++++++++++++++++++
 pkgs/tools/X11/xosview/default.nix  | 39 -----------------------------
 pkgs/top-level/all-packages.nix     |  2 --
 3 files changed, 39 insertions(+), 41 deletions(-)
 create mode 100644 pkgs/by-name/xo/xosview/package.nix
 delete mode 100644 pkgs/tools/X11/xosview/default.nix

diff --git a/pkgs/by-name/xo/xosview/package.nix b/pkgs/by-name/xo/xosview/package.nix
new file mode 100644
index 000000000000..3b09b150a0fc
--- /dev/null
+++ b/pkgs/by-name/xo/xosview/package.nix
@@ -0,0 +1,39 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, libX11
+, libXpm
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xosview";
+  version = "1.24";
+
+  src = fetchFromGitHub {
+    owner = "hills";
+    repo = finalAttrs.pname;
+    rev = finalAttrs.version;
+    hash = "sha256-9Pr7voJiCH7oBziMFRHCWxoyuGdndcdRD2POjiNT7yw=";
+  };
+
+  dontConfigure = true;
+
+  buildInputs = [
+    libX11
+    libXpm
+  ];
+
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+    "PLATFORM=linux"
+  ];
+
+  meta = with lib; {
+    homepage = "http://www.pogo.org.uk/~mark/xosview/";
+    description = "A classic system monitoring tool";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ AndersonTorres ];
+    platforms = with platforms; linux;
+  };
+})
+# TODO: generalize to other platforms
diff --git a/pkgs/tools/X11/xosview/default.nix b/pkgs/tools/X11/xosview/default.nix
deleted file mode 100644
index 3b09b150a0fc..000000000000
--- a/pkgs/tools/X11/xosview/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, libX11
-, libXpm
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xosview";
-  version = "1.24";
-
-  src = fetchFromGitHub {
-    owner = "hills";
-    repo = finalAttrs.pname;
-    rev = finalAttrs.version;
-    hash = "sha256-9Pr7voJiCH7oBziMFRHCWxoyuGdndcdRD2POjiNT7yw=";
-  };
-
-  dontConfigure = true;
-
-  buildInputs = [
-    libX11
-    libXpm
-  ];
-
-  makeFlags = [
-    "PREFIX=${placeholder "out"}"
-    "PLATFORM=linux"
-  ];
-
-  meta = with lib; {
-    homepage = "http://www.pogo.org.uk/~mark/xosview/";
-    description = "A classic system monitoring tool";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ AndersonTorres ];
-    platforms = with platforms; linux;
-  };
-})
-# TODO: generalize to other platforms
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f0a8d38bc769..ff0e43a317c7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -41509,8 +41509,6 @@ with pkgs;
 
   xosd = callPackage ../misc/xosd { };
 
-  xosview = callPackage ../tools/X11/xosview { };
-
   xosview2 = callPackage ../tools/X11/xosview2 { };
 
   xow_dongle-firmware = callPackage ../os-specific/linux/firmware/xow_dongle-firmware { };
