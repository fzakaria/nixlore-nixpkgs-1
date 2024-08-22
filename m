From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libvncserver: fix generated pkg-config file
Date: Thu, 22 Aug 2024 14:15:30 +0000
Message-ID: <336548.patch.1a9be3890137@nixpkgs.nixlore.dev>
In-Reply-To: <336548@nixpkgs.nixlore.dev>
References: <336548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336548/commits/1a9be38901373ae498f0f29dc7a4a2ca303c1e18
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libvncserver/default.nix        |  5 ++++
 .../libraries/libvncserver/pkgconfig.patch    | 28 +++++++++++++++++++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/libraries/libvncserver/pkgconfig.patch

diff --git a/pkgs/development/libraries/libvncserver/default.nix b/pkgs/development/libraries/libvncserver/default.nix
index 84e0dba1dd25..a6c78c3262fc 100644
--- a/pkgs/development/libraries/libvncserver/default.nix
+++ b/pkgs/development/libraries/libvncserver/default.nix
@@ -25,6 +25,11 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-kqVZeCTp+Z6BtB6nzkwmtkJ4wtmjlSQBg05lD02cVvQ=";
   };
 
+  patches = [
+    # fix generated pkg-config files
+    ./pkgconfig.patch
+  ];
+
   nativeBuildInputs = [
     cmake
   ];
diff --git a/pkgs/development/libraries/libvncserver/pkgconfig.patch b/pkgs/development/libraries/libvncserver/pkgconfig.patch
new file mode 100644
index 000000000000..0b98e9e0a79b
--- /dev/null
+++ b/pkgs/development/libraries/libvncserver/pkgconfig.patch
@@ -0,0 +1,28 @@
+diff --git a/libvncclient.pc.cmakein b/libvncclient.pc.cmakein
+index ceeda39d..2516e643 100644
+--- a/libvncclient.pc.cmakein
++++ b/libvncclient.pc.cmakein
+@@ -1,7 +1,7 @@
+ prefix=@CMAKE_INSTALL_PREFIX@
+ exec_prefix=@CMAKE_INSTALL_PREFIX@
+-libdir=@CMAKE_INSTALL_PREFIX@/@CMAKE_INSTALL_LIBDIR@
+-includedir=@CMAKE_INSTALL_PREFIX@/include
++libdir=@CMAKE_INSTALL_FULL_LIBDIR@
++includedir=@CMAKE_INSTALL_FULL_INCLUDEDIR@
+ 
+ Name: LibVNCClient
+ Description: A library for easy implementation of a VNC client.
+diff --git a/libvncserver.pc.cmakein b/libvncserver.pc.cmakein
+index 33ec6685..57244742 100644
+--- a/libvncserver.pc.cmakein
++++ b/libvncserver.pc.cmakein
+@@ -1,7 +1,7 @@
+ prefix=@CMAKE_INSTALL_PREFIX@
+ exec_prefix=@CMAKE_INSTALL_PREFIX@
+-libdir=@CMAKE_INSTALL_PREFIX@/@CMAKE_INSTALL_LIBDIR@
+-includedir=@CMAKE_INSTALL_PREFIX@/include
++libdir=@CMAKE_INSTALL_FULL_LIBDIR@
++includedir=@CMAKE_INSTALL_FULL_INCLUDEDIR@
+ 
+ Name: LibVNCServer
+ Description: A library for easy implementation of a VNC server.
