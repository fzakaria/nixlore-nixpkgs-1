From: "Maya Doshi" <maya-doshi@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ezstream: 0.6.0 -> 1.0.2
Date: Thu, 05 Jun 2025 02:08:50 +0000
Message-ID: <414113.patch.e38b81803841@nixpkgs.nixlore.dev>
In-Reply-To: <414113@nixpkgs.nixlore.dev>
References: <414113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414113/commits/e38b81803841ca0c580356c50de44f06a60cd04e
X-GitHub-Login: maya-doshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ez/ezstream/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ez/ezstream/package.nix b/pkgs/by-name/ez/ezstream/package.nix
index 49fa6efb868d..5ea87bb73e51 100644
--- a/pkgs/by-name/ez/ezstream/package.nix
+++ b/pkgs/by-name/ez/ezstream/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  check,
   libiconv,
   libshout,
   taglib,
@@ -11,13 +12,17 @@
 
 stdenv.mkDerivation rec {
   pname = "ezstream";
-  version = "0.6.0";
+  version = "1.0.2";
 
   src = fetchurl {
     url = "https://ftp.osuosl.org/pub/xiph/releases/ezstream/${pname}-${version}.tar.gz";
-    sha256 = "f86eb8163b470c3acbc182b42406f08313f85187bd9017afb8b79b02f03635c9";
+    hash = "sha256-Ed6Jf0ValbpYVGvc1AqV072mmGbsX3h5qDsCQSbFTCo=";
   };
 
+  checkInputs = [
+    check
+  ];
+
   buildInputs = [
     libiconv
     libshout
