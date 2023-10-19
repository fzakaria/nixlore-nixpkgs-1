From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] aws-c-io: 0.13.29 -> 0.13.35
Date: Thu, 19 Oct 2023 13:14:20 +0000
Message-ID: <262060.patch.4c8031d98cfb@nixpkgs.nixlore.dev>
In-Reply-To: <262060@nixpkgs.nixlore.dev>
References: <262060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262060/commits/4c8031d98cfb660791cc03359d11348f10b82438
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/awslabs/aws-c-io/compare/refs/tags/v0.13.29...v0.13.35

Changelog: https://github.com/awslabs/aws-c-io/releases/tag/v0.13.35
---
 .../libraries/aws-c-io/default.nix            | 33 +++++++++++++++----
 1 file changed, 26 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/aws-c-io/default.nix b/pkgs/development/libraries/aws-c-io/default.nix
index e1eb1939c212..a48570289236 100644
--- a/pkgs/development/libraries/aws-c-io/default.nix
+++ b/pkgs/development/libraries/aws-c-io/default.nix
@@ -1,20 +1,38 @@
-{ lib, stdenv, fetchFromGitHub, cmake, aws-c-cal, aws-c-common, nix, s2n-tls, Security }:
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, aws-c-cal
+, aws-c-common
+, nix
+, s2n-tls
+, Security
+}:
 
 stdenv.mkDerivation rec {
   pname = "aws-c-io";
-  version = "0.13.29";
+  version = "0.13.35";
 
   src = fetchFromGitHub {
     owner = "awslabs";
     repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-ZeogbjgpbqdCioLeb34CRol1Fa5BJOloAxxgE50yfQs=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-o6ZUfKBKZZczZFCiDpZVcC58DWDbRpaO2bBfptFlxiY=";
   };
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    aws-c-cal
+    aws-c-common
+    s2n-tls
+  ];
 
-  buildInputs = [ aws-c-cal aws-c-common s2n-tls ];
-  propagatedBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ Security ];
+  propagatedBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    Security
+  ];
 
   cmakeFlags = [
     "-DBUILD_SHARED_LIBS=ON"
@@ -27,6 +45,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "AWS SDK for C module for IO and TLS";
     homepage = "https://github.com/awslabs/aws-c-io";
+    changelog = "https://github.com/awslabs/aws-c-io/releases/tag/v${version}";
     license = licenses.asl20;
     platforms = platforms.unix;
     maintainers = with maintainers; [ orivej ];
