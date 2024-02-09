From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openexr_3: add patch for CVE-2023-5841
Date: Fri, 09 Feb 2024 23:57:11 +0000
Message-ID: <287615.patch.d2010692d7ed@nixpkgs.nixlore.dev>
In-Reply-To: <287615@nixpkgs.nixlore.dev>
References: <287615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287615/commits/d2010692d7ed63a9aa417f3fa0b17b35d52e9183
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/openexr/3.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/openexr/3.nix b/pkgs/development/libraries/openexr/3.nix
index 826c7b2c854f..dd0fa5103d98 100644
--- a/pkgs/development/libraries/openexr/3.nix
+++ b/pkgs/development/libraries/openexr/3.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, fetchpatch
 , cmake
 , imath
 , libdeflate
@@ -20,10 +21,16 @@ stdenv.mkDerivation rec {
 
   outputs = [ "bin" "dev" "out" "doc" ];
 
-  patches =
+  patches = [
+    (fetchpatch {
+      name = "CVE-2023-5841.patch";
+      url = "https://github.com/AcademySoftwareFoundation/openexr/commit/46944c3a87ebc6c5d9a9a4962a94569ba1082bc3.patch";
+      hash = "sha256-erWX8WHPKTDdQga1VpyvBDcLOJmBC81esRJdZIspMmA=";
+    })
+  ]
     # Disable broken test on musl libc
     # https://github.com/AcademySoftwareFoundation/openexr/issues/1556
-    lib.optional stdenv.hostPlatform.isMusl ./disable-iex-test.patch
+    ++ lib.optional stdenv.hostPlatform.isMusl ./disable-iex-test.patch
   ;
 
   # tests are determined to use /var/tmp on unix
