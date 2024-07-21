From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libvmi: move to pkgs/by-name
Date: Sun, 21 Jul 2024 09:51:07 +0000
Message-ID: <328873.patch.39fd9bbb58e4@nixpkgs.nixlore.dev>
In-Reply-To: <328873@nixpkgs.nixlore.dev>
References: <328873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328873/commits/39fd9bbb58e4026995405a4f022bac8964a5118c
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/li/libvmi/package.nix            | 50 +++++++++++++++++++
 pkgs/development/libraries/libvmi/default.nix | 50 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 50 insertions(+), 52 deletions(-)
 create mode 100644 pkgs/by-name/li/libvmi/package.nix
 delete mode 100644 pkgs/development/libraries/libvmi/default.nix

diff --git a/pkgs/by-name/li/libvmi/package.nix b/pkgs/by-name/li/libvmi/package.nix
new file mode 100644
index 000000000000..b350592147bc
--- /dev/null
+++ b/pkgs/by-name/li/libvmi/package.nix
@@ -0,0 +1,50 @@
+{ lib, stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  bison,
+  flex,
+  glib,
+  pkg-config,
+  json_c,
+  xen,
+  libvirt,
+  xenSupport ? true }:
+
+stdenv.mkDerivation rec {
+  pname = "libvmi";
+  version = "0.12.0";
+  libVersion = "0.0.12";
+
+  src = fetchFromGitHub {
+    owner = "libvmi";
+    repo = "libvmi";
+    rev = "v${version}";
+    sha256 = "0wbi2nasb1gbci6cq23g6kq7i10rwi1y7r44rl03icr5prqjpdyv";
+  };
+
+  buildInputs = [ glib libvirt json_c ] ++ (lib.optional xenSupport xen);
+  nativeBuildInputs = [ autoreconfHook bison flex pkg-config ];
+
+  configureFlags = lib.optional (!xenSupport) "--disable-xen";
+
+  # libvmi uses dlopen() for the xen libraries, however autoPatchelfHook doesn't work here
+  postFixup = lib.optionalString xenSupport ''
+    libvmi="$out/lib/libvmi.so.${libVersion}"
+    oldrpath=$(patchelf --print-rpath "$libvmi")
+    patchelf --set-rpath "$oldrpath:${lib.makeLibraryPath [ xen ]}" "$libvmi"
+  '';
+
+  meta = with lib; {
+    homepage = "https://libvmi.com/";
+    description = "C library for virtual machine introspection";
+    longDescription = ''
+      LibVMI is a C library with Python bindings that makes it easy to monitor the low-level
+      details of a running virtual machine by viewing its memory, trapping on hardware events,
+      and accessing the vCPU registers.
+    '';
+    license = with licenses; [ gpl3 lgpl3 ];
+    platforms = platforms.linux;
+    maintainers = [ ];
+    broken = true;
+  };
+}
diff --git a/pkgs/development/libraries/libvmi/default.nix b/pkgs/development/libraries/libvmi/default.nix
deleted file mode 100644
index b350592147bc..000000000000
--- a/pkgs/development/libraries/libvmi/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{ lib, stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  bison,
-  flex,
-  glib,
-  pkg-config,
-  json_c,
-  xen,
-  libvirt,
-  xenSupport ? true }:
-
-stdenv.mkDerivation rec {
-  pname = "libvmi";
-  version = "0.12.0";
-  libVersion = "0.0.12";
-
-  src = fetchFromGitHub {
-    owner = "libvmi";
-    repo = "libvmi";
-    rev = "v${version}";
-    sha256 = "0wbi2nasb1gbci6cq23g6kq7i10rwi1y7r44rl03icr5prqjpdyv";
-  };
-
-  buildInputs = [ glib libvirt json_c ] ++ (lib.optional xenSupport xen);
-  nativeBuildInputs = [ autoreconfHook bison flex pkg-config ];
-
-  configureFlags = lib.optional (!xenSupport) "--disable-xen";
-
-  # libvmi uses dlopen() for the xen libraries, however autoPatchelfHook doesn't work here
-  postFixup = lib.optionalString xenSupport ''
-    libvmi="$out/lib/libvmi.so.${libVersion}"
-    oldrpath=$(patchelf --print-rpath "$libvmi")
-    patchelf --set-rpath "$oldrpath:${lib.makeLibraryPath [ xen ]}" "$libvmi"
-  '';
-
-  meta = with lib; {
-    homepage = "https://libvmi.com/";
-    description = "C library for virtual machine introspection";
-    longDescription = ''
-      LibVMI is a C library with Python bindings that makes it easy to monitor the low-level
-      details of a running virtual machine by viewing its memory, trapping on hardware events,
-      and accessing the vCPU registers.
-    '';
-    license = with licenses; [ gpl3 lgpl3 ];
-    platforms = platforms.linux;
-    maintainers = [ ];
-    broken = true;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 80a71f731b9d..1ff207045f95 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31596,8 +31596,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) AppKit Cocoa Foundation;
   };
 
-  libvmi = callPackage ../development/libraries/libvmi { };
-
   libutp = callPackage ../applications/networking/p2p/libutp { };
   libutp_3_4 = callPackage ../applications/networking/p2p/libutp/3.4.nix { };
 
