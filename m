From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] aws-c-cal: refactor
Date: Thu, 19 Oct 2023 13:14:16 +0000
Message-ID: <262060.patch.3e683faa72bb@nixpkgs.nixlore.dev>
In-Reply-To: <262060@nixpkgs.nixlore.dev>
References: <262060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262060/commits/3e683faa72bba3ca1bc66d52728ee63ee39315eb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/aws-c-cal/default.nix           | 28 +++++++++++++++----
 1 file changed, 22 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/aws-c-cal/default.nix b/pkgs/development/libraries/aws-c-cal/default.nix
index 85f386dce905..ef3c24d154b8 100644
--- a/pkgs/development/libraries/aws-c-cal/default.nix
+++ b/pkgs/development/libraries/aws-c-cal/default.nix
@@ -1,4 +1,12 @@
-{ lib, stdenv, fetchFromGitHub, cmake, aws-c-common, nix, openssl, Security }:
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, aws-c-common
+, nix
+, openssl
+, Security
+}:
 
 stdenv.mkDerivation rec {
   pname = "aws-c-cal";
@@ -7,15 +15,22 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "awslabs";
     repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-21utcyQjEJBZlA+BB5gZIVmF1zyTE3FPWDQssDPoVbo=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-21utcyQjEJBZlA+BB5gZIVmF1zyTE3FPWDQssDPoVbo=";
   };
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [
+    cmake
+  ];
 
-  buildInputs = [ aws-c-common openssl ];
+  buildInputs = [
+    aws-c-common
+    openssl
+  ];
 
-  propagatedBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ Security ];
+  propagatedBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    Security
+  ];
 
   cmakeFlags = [
     "-DBUILD_SHARED_LIBS=ON"
@@ -28,6 +43,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "AWS Crypto Abstraction Layer ";
     homepage = "https://github.com/awslabs/aws-c-cal";
+    changelog = "https://github.com/awslabs/aws-c-cal/releases/tag/v${version}";
     license = licenses.asl20;
     platforms = platforms.unix;
     maintainers = with maintainers; [ orivej ];
