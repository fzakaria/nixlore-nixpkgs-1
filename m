From: "Albert Safin" <xzfcpw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] xpointerbarrier: move to by-name
Date: Sat, 27 Apr 2024 17:44:25 +0000
Message-ID: <307275.patch.09c5a08fb803@nixpkgs.nixlore.dev>
In-Reply-To: <307275@nixpkgs.nixlore.dev>
References: <307275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307275/commits/09c5a08fb803a20b387754a773994f607b0ace0d
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xp/xpointerbarrier/package.nix | 39 +++++++++++++++++++++
 pkgs/tools/X11/xpointerbarrier/default.nix  | 39 ---------------------
 pkgs/top-level/all-packages.nix             |  2 --
 3 files changed, 39 insertions(+), 41 deletions(-)
 create mode 100644 pkgs/by-name/xp/xpointerbarrier/package.nix
 delete mode 100644 pkgs/tools/X11/xpointerbarrier/default.nix

diff --git a/pkgs/by-name/xp/xpointerbarrier/package.nix b/pkgs/by-name/xp/xpointerbarrier/package.nix
new file mode 100644
index 000000000000..8621e7644365
--- /dev/null
+++ b/pkgs/by-name/xp/xpointerbarrier/package.nix
@@ -0,0 +1,39 @@
+{ lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  libX11,
+  libXfixes,
+  libXrandr,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xpointerbarrier";
+  version = "20.07";
+
+  src = fetchurl {
+    url = "https://www.uninformativ.de/git/xpointerbarrier/archives/xpointerbarrier-v${finalAttrs.version}.tar.gz";
+    hash = "sha256-V1sNAQjsPVSjJ2nhCSdZqZQA78pjUE0z3IU4+I85CpI=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    libX11
+    libXfixes
+    libXrandr
+  ];
+
+  makeFlags = [ "prefix=$(out)" ];
+
+  meta = with lib; {
+    homepage = "https://www.uninformativ.de/git/xpointerbarrier/file/README.html";
+    description = "Create X11 pointer barriers around your working area";
+    license = licenses.mit;
+    maintainers = with maintainers; [ AndersonTorres xzfc ];
+    platforms = platforms.linux;
+    mainProgram = "xpointerbarrier";
+  };
+})
diff --git a/pkgs/tools/X11/xpointerbarrier/default.nix b/pkgs/tools/X11/xpointerbarrier/default.nix
deleted file mode 100644
index 8621e7644365..000000000000
--- a/pkgs/tools/X11/xpointerbarrier/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  libX11,
-  libXfixes,
-  libXrandr,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xpointerbarrier";
-  version = "20.07";
-
-  src = fetchurl {
-    url = "https://www.uninformativ.de/git/xpointerbarrier/archives/xpointerbarrier-v${finalAttrs.version}.tar.gz";
-    hash = "sha256-V1sNAQjsPVSjJ2nhCSdZqZQA78pjUE0z3IU4+I85CpI=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-  ];
-
-  buildInputs = [
-    libX11
-    libXfixes
-    libXrandr
-  ];
-
-  makeFlags = [ "prefix=$(out)" ];
-
-  meta = with lib; {
-    homepage = "https://www.uninformativ.de/git/xpointerbarrier/file/README.html";
-    description = "Create X11 pointer barriers around your working area";
-    license = licenses.mit;
-    maintainers = with maintainers; [ AndersonTorres xzfc ];
-    platforms = platforms.linux;
-    mainProgram = "xpointerbarrier";
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c3e20bacd40b..833ab80fcfd3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35937,8 +35937,6 @@ with pkgs;
 
   xplugd = callPackage ../tools/X11/xplugd { };
 
-  xpointerbarrier = callPackage ../tools/X11/xpointerbarrier { };
-
   xkb-switch = callPackage ../tools/X11/xkb-switch { };
 
   xkb-switch-i3 = callPackage ../tools/X11/xkb-switch-i3 { };
