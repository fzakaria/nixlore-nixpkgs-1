From: "alina sireneva" <alina@tei.su>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] innoextract: fixed darwin build
Date: Tue, 21 May 2024 11:18:05 +0000
Message-ID: <313370.patch.1e3397fd4b28@nixpkgs.nixlore.dev>
In-Reply-To: <313370@nixpkgs.nixlore.dev>
References: <313370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313370/commits/1e3397fd4b28f85909f7d861db9996c5eccf82a6
X-GitHub-Login: teidesu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/archivers/innoextract/default.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/archivers/innoextract/default.nix b/pkgs/tools/archivers/innoextract/default.nix
index 470cde6eb426..386c6349d088 100644
--- a/pkgs/tools/archivers/innoextract/default.nix
+++ b/pkgs/tools/archivers/innoextract/default.nix
@@ -1,6 +1,14 @@
-{ lib, stdenv, fetchurl, cmake, makeWrapper
-, boost, xz
-, withGog ? false, unar ? null }:
+{ lib
+, stdenv
+, fetchurl
+, cmake
+, makeWrapper
+, boost
+, xz
+, libiconv
+, withGog ? false
+, unar ? null
+}:
 
 stdenv.mkDerivation rec {
   pname = "innoextract";
@@ -11,7 +19,8 @@ stdenv.mkDerivation rec {
     sha256 = "09l1z1nbl6ijqqwszdwch9mqr54qb7df0wp2sd77v17dq6gsci33";
   };
 
-  buildInputs = [ xz boost ];
+  buildInputs = [ xz boost ]
+    ++ lib.optionals stdenv.isDarwin [ libiconv ];
 
   # Python is reported as missing during the build, however
   # including Python does not change the output.
