From: "Ali Rizvi" <perm-iterate-0b@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] libusbmuxd: 2.1.0 -> 2.1.0-unstable-2024-04-16
Date: Thu, 19 Sep 2024 00:18:03 +0000
Message-ID: <342912.patch.004ce3434814@nixpkgs.nixlore.dev>
In-Reply-To: <342912@nixpkgs.nixlore.dev>
References: <342912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342912/commits/004ce34348140c2872b867508b16dc642e824a4d
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libusbmuxd/package.nix | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/li/libusbmuxd/package.nix b/pkgs/by-name/li/libusbmuxd/package.nix
index cb77300acec0..2b3fa8f9b8fb 100644
--- a/pkgs/by-name/li/libusbmuxd/package.nix
+++ b/pkgs/by-name/li/libusbmuxd/package.nix
@@ -8,15 +8,15 @@
   libimobiledevice-glue,
 }:
 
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
 
   nativeBuildInputs = [
@@ -30,14 +30,14 @@ stdenv.mkDerivation rec {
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
+    license = licenses.lgpl21Plus;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ frontear ];
   };
-}
+})
