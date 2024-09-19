From: "Ali Rizvi" <perm-iterate-0b@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] libusbmuxd: 2.1.0 -> 2.1.0-unstable-2024-04-16
Date: Thu, 19 Sep 2024 05:10:38 +0000
Message-ID: <342961.patch.165b464288d5@nixpkgs.nixlore.dev>
In-Reply-To: <342961@nixpkgs.nixlore.dev>
References: <342961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342961/commits/165b464288d544fd7acf90797094694b90764d5c
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libusbmuxd/package.nix | 37 +++++++++++++++-----------
 1 file changed, 22 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/li/libusbmuxd/package.nix b/pkgs/by-name/li/libusbmuxd/package.nix
index cb77300acec0..7d1fef3e728d 100644
--- a/pkgs/by-name/li/libusbmuxd/package.nix
+++ b/pkgs/by-name/li/libusbmuxd/package.nix
@@ -2,42 +2,49 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  unstableGitUpdater,
+
   autoreconfHook,
   pkg-config,
-  libplist,
+
   libimobiledevice-glue,
+  libplist,
 }:
-
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libusbmuxd";
-  version = "2.1.0";
+  version = "2.1.0-unstable-2024-04-16";
 
   src = fetchFromGitHub {
     owner = "libimobiledevice";
-    repo = pname;
-    rev = version;
-    hash = "sha256-coQqNGPsqrOYbBjO0eQZQNK8ZTB+ZzfMWvQ6Z1by9PY=";
+    repo = "libusbmuxd";
+    rev = "a7f0543fb1ecb20ac7121c0fd77297200e0e43fc";
+    hash = "sha256-CETq4sguBwtIufwraMwMmzFcNm7MTkitvfM2jF2G02E=";
   };
 
+  passthru.updateScript = unstableGitUpdater { };
+
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
   ];
 
   buildInputs = [
-    libplist
     libimobiledevice-glue
+    libplist
   ];
 
   preAutoreconf = ''
-    export RELEASE_VERSION=${version}
+    export RELEASE_VERSION=${finalAttrs.version}
   '';
 
-  meta = {
-    description = "Client library to multiplex connections from and to iOS devices";
+  meta = with lib; {
     homepage = "https://github.com/libimobiledevice/libusbmuxd";
-    license = lib.licenses.lgpl21Plus;
-    platforms = lib.platforms.unix;
-    maintainers = [ ];
+    description = "Client library to multiplex connections from and to iOS devices";
+    license = with licenses; [
+      gpl2Only
+      lgpl21Only
+    ];
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ frontear ];
   };
-}
+})
