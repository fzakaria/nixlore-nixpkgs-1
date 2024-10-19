From: "fliiiix" <hi@l33t.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libamqpcpp: build with cmake support
Date: Sat, 19 Oct 2024 12:55:26 +0000
Message-ID: <349764.patch.f25c0853b511@nixpkgs.nixlore.dev>
In-Reply-To: <349764@nixpkgs.nixlore.dev>
References: <349764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349764/commits/f25c0853b511abeb674386bd6331be6bf9b1d267
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libamqpcpp/package.nix | 26 ++++++++++++++++----------
 1 file changed, 16 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/li/libamqpcpp/package.nix b/pkgs/by-name/li/libamqpcpp/package.nix
index 8905f2c4da3e..a90098b269e2 100644
--- a/pkgs/by-name/li/libamqpcpp/package.nix
+++ b/pkgs/by-name/li/libamqpcpp/package.nix
@@ -1,29 +1,35 @@
-{ lib, stdenv, fetchFromGitHub, openssl }:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  openssl,
+}:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libamqpcpp";
   version = "4.3.27";
 
   src = fetchFromGitHub {
     owner = "CopernicaMarketingSoftware";
     repo = "AMQP-CPP";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     sha256 = "sha256-iaOXdDIJOBXHyjE07CvU4ApTh71lmtMCyU46AV+MGXQ=";
   };
 
   buildInputs = [ openssl ];
+  nativeBuildInputs = [ cmake ];
 
   patches = [ ./libamqpcpp-darwin.patch ];
 
-  makeFlags = [ "PREFIX=$(out)" ];
-
   enableParallelBuilding = true;
+  doCheck = true;
 
-  meta = with lib; {
+  meta = {
     description = "Library for communicating with a RabbitMQ server";
     homepage = "https://github.com/CopernicaMarketingSoftware/AMQP-CPP";
-    license = licenses.asl20;
-    maintainers = [ maintainers.mjp ];
-    platforms = platforms.all;
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ mjp ];
+    platforms = lib.platforms.all;
   };
-}
+})
