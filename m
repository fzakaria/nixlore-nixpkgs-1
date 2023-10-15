From: "Armando Ramirez" <armando.m.ramirez@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] lager builds
Date: Sun, 15 Oct 2023 03:03:44 +0000
Message-ID: <261146.patch.635e94b0bd1c@nixpkgs.nixlore.dev>
In-Reply-To: <261146@nixpkgs.nixlore.dev>
References: <261146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261146/commits/635e94b0bd1cbab7c967d3f2e668114d830c6b78
X-GitHub-Login: ramirez7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/lager/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/libraries/lager/default.nix b/pkgs/development/libraries/lager/default.nix
index 45c859181a93..6cdade66bef0 100644
--- a/pkgs/development/libraries/lager/default.nix
+++ b/pkgs/development/libraries/lager/default.nix
@@ -2,6 +2,10 @@
 , stdenv
 , fetchFromGitHub
 , cmake
+, sass
+, boost
+, immer
+, zug
 }:
 
 stdenv.mkDerivation rec {
@@ -17,6 +21,13 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake ];
 
+  buildInputs = [ boost immer zug ];
+
+  cmakeFlags = [
+    "-Dlager_BUILD_TESTS=OFF"
+    "-Dlager_BUILD_EXAMPLES=OFF"
+  ];
+
   meta = with lib; {
     description = "C++ library for value-oriented design using the unidirectional data-flow architecture — Redux for C++";
     homepage = "https://github.com/arximboldi/lager";
