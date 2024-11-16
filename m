From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] libpqxx: 7.7.5 -> 7.9.2
Date: Sat, 16 Nov 2024 09:15:59 +0000
Message-ID: <356414.patch.ec6a62b74c05@nixpkgs.nixlore.dev>
In-Reply-To: <356414@nixpkgs.nixlore.dev>
References: <356414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356414/commits/ec6a62b74c0578cead6f89af59183e6f1a50ba64
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: superherointj <5861043+superherointj@users.noreply.github.com>
---
 pkgs/by-name/li/libpqxx/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libpqxx/package.nix b/pkgs/by-name/li/libpqxx/package.nix
index eedc835c8ea6..73c7a2819aed 100644
--- a/pkgs/by-name/li/libpqxx/package.nix
+++ b/pkgs/by-name/li/libpqxx/package.nix
@@ -8,16 +8,17 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libpqxx";
-  version = "7.7.5";
+  version = "7.9.2";
 
   src = fetchFromGitHub {
     owner = "jtv";
     repo = "libpqxx";
     rev = finalAttrs.version;
-    hash = "sha256-mvGPMbk4b8NmPvzy5hS+Au69NtDGha8ONTEQf6I3VZE=";
+    hash = "sha256-I5e0iqXlZqDOMa1PlnrxpcKt1c2mbnSbVQrpi1Gh25o=";
   };
 
   nativeBuildInputs = [
+    postgresql
     python3
   ];
 
@@ -25,8 +26,8 @@ stdenv.mkDerivation (finalAttrs: {
     postgresql
   ];
 
-  preConfigure = ''
-    patchShebangs ./tools/splitconfig
+  postPatch = ''
+    patchShebangs ./tools/splitconfig.py
   '';
 
   configureFlags = [
