From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] liberasurecode: add passthru.tests.pkg-config, meta.pkgConfigModules
Date: Sun, 01 Sep 2024 19:45:47 +0000
Message-ID: <338883.patch.f510a49e54ed@nixpkgs.nixlore.dev>
In-Reply-To: <338883@nixpkgs.nixlore.dev>
References: <338883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338883/commits/f510a49e54ed793cbe7a258e19b7ae5595c326b8
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liberasurecode/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/liberasurecode/package.nix b/pkgs/by-name/li/liberasurecode/package.nix
index e2ae9d380f83..1f4cb055cc99 100644
--- a/pkgs/by-name/li/liberasurecode/package.nix
+++ b/pkgs/by-name/li/liberasurecode/package.nix
@@ -5,10 +5,11 @@
   doxygen,
   fetchFromGitHub,
   installShellFiles,
+  testers,
   zlib,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "liberasurecode";
   version = "1.6.4";
 
@@ -21,7 +22,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "openstack";
     repo = "liberasurecode";
-    rev = "refs/tags/${version}";
+    rev = "refs/tags/${finalAttrs.version}";
     hash = "sha256-KYXlRjUudWhFbhyv9V1fmqwBw3/vTBfusxafaNG+Q40=";
   };
 
@@ -56,10 +57,15 @@ stdenv.mkDerivation rec {
 
   checkTarget = "test";
 
+  passthru.tests.pkg-config = testers.hasPkgConfigModules {
+    package = finalAttrs.finalPackage;
+  };
+
   meta = with lib; {
     description = "Erasure Code API library written in C with pluggable Erasure Code backends";
     homepage = "https://github.com/openstack/liberasurecode";
     license = licenses.bsd2;
     maintainers = teams.openstack.members;
+    pkgConfigModules = [ "erasurecode-1" ];
   };
-}
+})
