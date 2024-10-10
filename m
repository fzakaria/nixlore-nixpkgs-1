From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] usrsctp: backport build fix for FreeBSD 14
Date: Thu, 10 Oct 2024 11:10:17 +0000
Message-ID: <347714.patch.32f50d5b3c79@nixpkgs.nixlore.dev>
In-Reply-To: <347714@nixpkgs.nixlore.dev>
References: <347714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347714/commits/32f50d5b3c791d9f9b7847ca2204419b40e88f63
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/usrsctp/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/usrsctp/default.nix b/pkgs/development/libraries/usrsctp/default.nix
index 8b172ebb45d7..58448d0a453d 100644
--- a/pkgs/development/libraries/usrsctp/default.nix
+++ b/pkgs/development/libraries/usrsctp/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchFromGitHub, cmake }:
+{ stdenv, lib, fetchFromGitHub, fetchpatch, cmake }:
 
 stdenv.mkDerivation rec {
   pname = "usrsctp";
@@ -16,6 +16,12 @@ stdenv.mkDerivation rec {
     # errors. These issues are fixed in the master branch, but a new release with them has not
     # been made. The following patch can be dropped once a release has been made.
     ./clang-fix-build.patch
+
+    (fetchpatch {
+      name = "freebsd-14.patch";
+      url = "https://github.com/sctplab/usrsctp/commit/ac559d2a95277e5e0827e9ee5a1d3b1b50e0822a.patch";
+      hash = "sha256-QBlzH37Xwwnn1y8pM941Zesz18p2EazfeD0lCU8n6nI=";
+    })
   ];
 
   nativeBuildInputs = [ cmake ];
