From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] pkgsCross.mingwW64.libimobiledevice-glue: fix build
Date: Sat, 13 Jul 2024 18:26:52 +0000
Message-ID: <326880.patch.a48044a95fd5@nixpkgs.nixlore.dev>
In-Reply-To: <326880@nixpkgs.nixlore.dev>
References: <326880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326880/commits/a48044a95fd539a3dbb82dc902b52156e95fa353
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libimobiledevice-glue/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libimobiledevice-glue/default.nix b/pkgs/development/libraries/libimobiledevice-glue/default.nix
index 13a2e83d0473..715cc43c70ca 100644
--- a/pkgs/development/libraries/libimobiledevice-glue/default.nix
+++ b/pkgs/development/libraries/libimobiledevice-glue/default.nix
@@ -19,6 +19,8 @@ stdenv.mkDerivation rec {
   };
 
   preAutoreconf = ''
+    substituteInPlace src/Makefile.am \
+      --replace-fail Iphlpapi iphlpapi
     export RELEASE_VERSION=${version}
   '';
 
@@ -39,7 +41,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/libimobiledevice/libimobiledevice-glue";
     description = "Library with common code used by the libraries and tools around the libimobiledevice project";
     license = licenses.lgpl21Plus;
-    platforms = platforms.unix;
+    platforms = platforms.unix ++ platforms.windows;
     maintainers = [ ];
   };
 }
