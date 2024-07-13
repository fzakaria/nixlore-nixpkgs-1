From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] pkgsCross.mingwW64.libusbmuxd: fix build
Date: Sat, 13 Jul 2024 18:26:53 +0000
Message-ID: <326880.patch.8c624412e321@nixpkgs.nixlore.dev>
In-Reply-To: <326880@nixpkgs.nixlore.dev>
References: <326880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326880/commits/8c624412e3212d63d596e3adaf88a360c3060d75
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libusbmuxd/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libusbmuxd/package.nix b/pkgs/by-name/li/libusbmuxd/package.nix
index cb77300acec0..0d852be7a04b 100644
--- a/pkgs/by-name/li/libusbmuxd/package.nix
+++ b/pkgs/by-name/li/libusbmuxd/package.nix
@@ -30,6 +30,8 @@ stdenv.mkDerivation rec {
   ];
 
   preAutoreconf = ''
+    substituteInPlace src/Makefile.am \
+      --replace-fail Iphlpapi iphlpapi
     export RELEASE_VERSION=${version}
   '';
 
@@ -37,7 +39,7 @@ stdenv.mkDerivation rec {
     description = "Client library to multiplex connections from and to iOS devices";
     homepage = "https://github.com/libimobiledevice/libusbmuxd";
     license = lib.licenses.lgpl21Plus;
-    platforms = lib.platforms.unix;
+    platforms = with lib.platforms; unix ++ windows;
     maintainers = [ ];
   };
 }
