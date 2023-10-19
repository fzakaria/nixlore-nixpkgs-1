From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] aws-c-event-stream: 0.3.1 -> 0.3.2
Date: Thu, 19 Oct 2023 13:14:18 +0000
Message-ID: <262060.patch.1db1d1a75efd@nixpkgs.nixlore.dev>
In-Reply-To: <262060@nixpkgs.nixlore.dev>
References: <262060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262060/commits/1db1d1a75efdbde825b507ad5ef53bbe4ab98faa
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/awslabs/aws-c-event-stream/compare/refs/tags/v0.3.1...v0.3.2

Changelog: https://github.com/awslabs/aws-c-event-stream/releases/tag/v0.3.2
---
 .../libraries/aws-c-event-stream/default.nix  | 35 +++++++++++++++----
 1 file changed, 28 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/aws-c-event-stream/default.nix b/pkgs/development/libraries/aws-c-event-stream/default.nix
index 6b3c8af43f50..ad9c42bc130c 100644
--- a/pkgs/development/libraries/aws-c-event-stream/default.nix
+++ b/pkgs/development/libraries/aws-c-event-stream/default.nix
@@ -1,20 +1,40 @@
-{ lib, stdenv, fetchFromGitHub, cmake, aws-c-cal, aws-c-common, aws-c-io, aws-checksums, nix, s2n-tls, libexecinfo }:
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, aws-c-cal
+, aws-c-common
+, aws-c-io
+, aws-checksums
+, nix
+, s2n-tls
+, libexecinfo
+}:
 
 stdenv.mkDerivation rec {
   pname = "aws-c-event-stream";
-  version = "0.3.1";
+  version = "0.3.2";
 
   src = fetchFromGitHub {
     owner = "awslabs";
     repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-2MPTr1vSUPuemdlQIalZTp6eGXJl3Xr1eUEnZjikBzg=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-uKprdBJn9yHDm2HCBOiuanizCtLi/VKrvUUScNv6OPY=";
   };
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [
+    cmake
+  ];
 
-  buildInputs = [ aws-c-cal aws-c-common aws-c-io aws-checksums s2n-tls ]
-    ++ lib.optional stdenv.hostPlatform.isMusl libexecinfo;
+  buildInputs = [
+    aws-c-cal
+    aws-c-common
+    aws-c-io
+    aws-checksums
+    s2n-tls
+  ] ++ lib.optional stdenv.hostPlatform.isMusl [
+    libexecinfo
+  ];
 
   cmakeFlags = [
     "-DBUILD_SHARED_LIBS:BOOL=ON"
@@ -27,6 +47,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "C99 implementation of the vnd.amazon.eventstream content-type";
     homepage = "https://github.com/awslabs/aws-c-event-stream";
+    changelog = "https://github.com/awslabs/aws-c-event-stream/releases/tag/v${version}";
     license = licenses.asl20;
     platforms = platforms.unix;
     maintainers = with maintainers; [ orivej eelco ];
