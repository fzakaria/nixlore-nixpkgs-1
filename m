From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipmitool: 1.8.19-unstable-2023-01-12 -> 1.8.19-unstable-2025-02-18
Date: Sat, 26 Apr 2025 12:03:36 +0000
Message-ID: <402008.patch.518042d54130@nixpkgs.nixlore.dev>
In-Reply-To: <402008@nixpkgs.nixlore.dev>
References: <402008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402008/commits/518042d541308e1e97bd7ebcf8ff0b23f83d6659
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ipmi_fru.c build failure has been fixed upstream in
https://codeberg.org/IPMITool/ipmitool/commit/bf774149ae7f74c12164a5b021b23520c5ca4016

The project has moved to Codeberg, as the author has been banned from GitHub:
https://codeberg.org/IPMITool/ipmitool/commit/1f103c7a83684dd4543c15a71532ca1d2e244f38
---
 pkgs/by-name/ip/ipmitool/package.nix | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ip/ipmitool/package.nix b/pkgs/by-name/ip/ipmitool/package.nix
index 4c43972a5903..9a4e2b2cb1ce 100644
--- a/pkgs/by-name/ip/ipmitool/package.nix
+++ b/pkgs/by-name/ip/ipmitool/package.nix
@@ -1,7 +1,7 @@
 {
   stdenv,
   lib,
-  fetchFromGitHub,
+  fetchFromGitea,
   autoreconfHook,
   pkg-config,
   openssl,
@@ -17,13 +17,14 @@ let
 in
 stdenv.mkDerivation {
   pname = "ipmitool";
-  version = "1.8.19-unstable-2023-01-12";
+  version = "1.8.19-unstable-2025-02-18";
 
-  src = fetchFromGitHub {
-    owner = "ipmitool";
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "IPMITool";
     repo = "ipmitool";
-    rev = "be11d948f89b10be094e28d8a0a5e8fb532c7b60";
-    hash = "sha256-5s0F2cTZdmRb/I0rPqX/8KgK/7b5VCl3Hj/ALKpGbMQ=";
+    rev = "3c91e6d91ec6090fe548c55ef301c33ff20c8ed8";
+    hash = "sha256-7R3jmPPd8+yKs7Q1vlU/ZaZusZVB0s+xc1HGeLyLdk0=";
   };
 
   nativeBuildInputs = [
@@ -37,10 +38,6 @@ stdenv.mkDerivation {
   ];
 
   postPatch = ''
-    # Fixes `ipmi_fru.c:1556:41: error: initialization of 'struct fru_multirec_mgmt *' from incompatible pointer type 'struct fru_multirect_mgmt *' []`
-    # Probably fine before GCC14, but this is an error now.
-    substituteInPlace lib/ipmi_fru.c \
-      --replace-fail fru_multirect_mgmt fru_multirec_mgmt
     cp ${iana-enterprise-numbers} enterprise-numbers
   '';
 
@@ -50,7 +47,7 @@ stdenv.mkDerivation {
     description = "Command-line interface to IPMI-enabled devices";
     mainProgram = "ipmitool";
     license = lib.licenses.bsd3;
-    homepage = "https://github.com/ipmitool/ipmitool";
+    homepage = "https://codeberg.org/IPMITool/ipmitool";
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ fpletz ];
   };
