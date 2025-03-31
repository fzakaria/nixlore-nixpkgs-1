From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ipmitool: 1.8.19 -> 1.8.19-unstable-2023-01-12
Date: Mon, 31 Mar 2025 17:27:24 +0000
Message-ID: <394962.patch.85f3164505be@nixpkgs.nixlore.dev>
In-Reply-To: <394962@nixpkgs.nixlore.dev>
References: <394962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394962/commits/85f3164505bee57b3dd917b6f7d5b1140f1118ab
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/ipmitool/package.nix | 29 +++++++++++++++++-----------
 1 file changed, 18 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ip/ipmitool/package.nix b/pkgs/by-name/ip/ipmitool/package.nix
index 0938a8f75d7e..866f6b9fd150 100644
--- a/pkgs/by-name/ip/ipmitool/package.nix
+++ b/pkgs/by-name/ip/ipmitool/package.nix
@@ -3,42 +3,49 @@
   lib,
   fetchFromGitHub,
   autoreconfHook,
+  pkg-config,
   openssl,
   readline,
   fetchurl,
 }:
 
 let
-
   iana-enterprise-numbers = fetchurl {
     url = "https://web.archive.org/web/20230312103209id_/https://www.iana.org/assignments/enterprise-numbers.txt";
     sha256 = "sha256-3Z5uoOYfbF1o6MSgvnr00w4Z5w4IHc56L1voKDzeH/w=";
   };
-
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "ipmitool";
-  version = "1.8.19";
+  version = "1.8.19-unstable-2023-01-12";
 
   src = fetchFromGitHub {
-    owner = pname;
-    repo = pname;
-    rev = "IPMITOOL_${lib.replaceStrings [ "." ] [ "_" ] version}";
-    hash = "sha256-VVYvuldRIHhaIUibed9cLX8Avfy760fdBLNO8MoUKCk=";
+    owner = "ipmitool";
+    repo = "ipmitool";
+    rev = "be11d948f89b10be094e28d8a0a5e8fb532c7b60";
+    hash = "sha256-5s0F2cTZdmRb/I0rPqX/8KgK/7b5VCl3Hj/ALKpGbMQ=";
   };
 
-  nativeBuildInputs = [ autoreconfHook ];
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
   buildInputs = [
     openssl
     readline
   ];
 
   postPatch = ''
-    substituteInPlace configure.ac \
-      --replace 'AC_MSG_WARN([** Neither wget nor curl could be found.])' 'AM_CONDITIONAL([DOWNLOAD], [true])'
+    # Fixes `ipmi_fru.c:1556:41: error: initialization of 'struct fru_multirec_mgmt *' from incompatible pointer type 'struct fru_multirect_mgmt *' []`
+    # Probably fine before GCC14, but this is an error now.
+    substituteInPlace lib/ipmi_fru.c \
+      --replace-fail fru_multirect_mgmt fru_multirec_mgmt
     cp ${iana-enterprise-numbers} enterprise-numbers
   '';
 
+  configureFlags = [ "--disable-registry-download" ];
+
   meta = with lib; {
     description = "Command-line interface to IPMI-enabled devices";
     mainProgram = "ipmitool";
