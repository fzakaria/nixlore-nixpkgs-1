From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] libcap_ng: add pkg-config passthru test
Date: Wed, 25 Jun 2025 18:47:00 +0000
Message-ID: <420001.patch.7b7a1f135984@nixpkgs.nixlore.dev>
In-Reply-To: <420001@nixpkgs.nixlore.dev>
References: <420001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420001/commits/7b7a1f1359846b7b9f97bc61dfc768a65fdffec7
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcap_ng/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/li/libcap_ng/package.nix b/pkgs/by-name/li/libcap_ng/package.nix
index 1e6d2f83ff70..a1b156bad8c8 100644
--- a/pkgs/by-name/li/libcap_ng/package.nix
+++ b/pkgs/by-name/li/libcap_ng/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -26,10 +27,17 @@ stdenv.mkDerivation (finalAttrs: {
     "--without-python"
   ];
 
+  passthru = {
+    tests = {
+      pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+    };
+  };
+
   meta = {
     changelog = "https://people.redhat.com/sgrubb/libcap-ng/ChangeLog";
     description = "Library for working with POSIX capabilities";
     homepage = "https://people.redhat.com/sgrubb/libcap-ng/";
+    pkgConfigModules = [ "libcap-ng" ];
     platforms = lib.platforms.linux;
     license = lib.licenses.lgpl21;
   };
