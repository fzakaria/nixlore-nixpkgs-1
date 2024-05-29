From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] knxd: migrate to by-name
Date: Wed, 29 May 2024 17:27:56 +0000
Message-ID: <315681.patch.76eed12770d1@nixpkgs.nixlore.dev>
In-Reply-To: <315681@nixpkgs.nixlore.dev>
References: <315681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315681/commits/76eed12770d1139ffccaea68717e31cdacb8bc7f
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kn/knxd/package.nix | 58 ++++++++++++++++++++++++++++++++
 pkgs/servers/knxd/default.nix    | 58 --------------------------------
 pkgs/top-level/all-packages.nix  |  2 --
 3 files changed, 58 insertions(+), 60 deletions(-)
 create mode 100644 pkgs/by-name/kn/knxd/package.nix
 delete mode 100644 pkgs/servers/knxd/default.nix

diff --git a/pkgs/by-name/kn/knxd/package.nix b/pkgs/by-name/kn/knxd/package.nix
new file mode 100644
index 000000000000..38e09d579745
--- /dev/null
+++ b/pkgs/by-name/kn/knxd/package.nix
@@ -0,0 +1,58 @@
+{ lib
+, stdenv
+, buildPackages
+, fetchFromGitHub
+, autoreconfHook
+, pkg-config
+, indent
+, perl
+, argp-standalone
+, fmt_9
+, libev
+, withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd, systemd
+, withUsb ? stdenv.isLinux, libusb1
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "knxd";
+  version = "0.14.61";
+
+  src = fetchFromGitHub {
+    owner = "knxd";
+    repo = "knxd";
+    rev = finalAttrs.version;
+    hash = "sha256-b8svjGaxW8YqonhXewebDUitezKoMcZxcUFGd2EKZQ4=";
+  };
+
+  postPatch = ''
+    sed -i '2i echo ${finalAttrs.version}; exit' tools/version.sh
+    sed -i '2i exit' tools/get_libfmt
+  '';
+
+  nativeBuildInputs = [ autoreconfHook pkg-config indent perl ];
+
+  buildInputs = [ fmt_9 libev ]
+    ++ lib.optional withSystemd systemd
+    ++ lib.optional withUsb libusb1
+    ++ lib.optional stdenv.isDarwin argp-standalone;
+
+  configureFlags = [
+    (lib.enableFeature withSystemd "systemd")
+    (lib.enableFeature withUsb "usb")
+  ];
+
+  depsBuildBuild = [ buildPackages.stdenv.cc ];
+
+  installFlags = lib.optionals withSystemd [
+    "systemdsystemunitdir=$(out)/lib/systemd/system"
+    "systemdsysusersdir=$(out)/lib/sysusers.d"
+  ];
+
+  meta = with lib; {
+    description = "Advanced router/gateway for KNX";
+    homepage = "https://github.com/knxd/knxd";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ sikmir ];
+    platforms = platforms.unix;
+  };
+})
diff --git a/pkgs/servers/knxd/default.nix b/pkgs/servers/knxd/default.nix
deleted file mode 100644
index 38e09d579745..000000000000
--- a/pkgs/servers/knxd/default.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{ lib
-, stdenv
-, buildPackages
-, fetchFromGitHub
-, autoreconfHook
-, pkg-config
-, indent
-, perl
-, argp-standalone
-, fmt_9
-, libev
-, withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd, systemd
-, withUsb ? stdenv.isLinux, libusb1
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "knxd";
-  version = "0.14.61";
-
-  src = fetchFromGitHub {
-    owner = "knxd";
-    repo = "knxd";
-    rev = finalAttrs.version;
-    hash = "sha256-b8svjGaxW8YqonhXewebDUitezKoMcZxcUFGd2EKZQ4=";
-  };
-
-  postPatch = ''
-    sed -i '2i echo ${finalAttrs.version}; exit' tools/version.sh
-    sed -i '2i exit' tools/get_libfmt
-  '';
-
-  nativeBuildInputs = [ autoreconfHook pkg-config indent perl ];
-
-  buildInputs = [ fmt_9 libev ]
-    ++ lib.optional withSystemd systemd
-    ++ lib.optional withUsb libusb1
-    ++ lib.optional stdenv.isDarwin argp-standalone;
-
-  configureFlags = [
-    (lib.enableFeature withSystemd "systemd")
-    (lib.enableFeature withUsb "usb")
-  ];
-
-  depsBuildBuild = [ buildPackages.stdenv.cc ];
-
-  installFlags = lib.optionals withSystemd [
-    "systemdsystemunitdir=$(out)/lib/systemd/system"
-    "systemdsysusersdir=$(out)/lib/sysusers.d"
-  ];
-
-  meta = with lib; {
-    description = "Advanced router/gateway for KNX";
-    homepage = "https://github.com/knxd/knxd";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ sikmir ];
-    platforms = platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 16108f9ccc81..2089e9876331 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5621,8 +5621,6 @@ with pkgs;
 
   klog = qt5.callPackage ../applications/radio/klog { };
 
-  knxd = callPackage ../servers/knxd { };
-
   komga = callPackage ../servers/komga { };
 
   komorebi = callPackage ../applications/graphics/komorebi { };
