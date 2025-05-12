From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sta: enable tests
Date: Mon, 12 May 2025 03:23:10 +0000
Message-ID: <406336.patch.fcb56b6c7a83@nixpkgs.nixlore.dev>
In-Reply-To: <406336@nixpkgs.nixlore.dev>
References: <406336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406336/commits/fcb56b6c7a83eed2e53ed5cd34592cb9ad4d46b0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c4f6f75afc6932a12e5e6605bc24afb4199e1315)
---
 pkgs/by-name/st/sta/package.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/by-name/st/sta/package.nix b/pkgs/by-name/st/sta/package.nix
index c7487086bef6..b0b00a3d4e64 100644
--- a/pkgs/by-name/st/sta/package.nix
+++ b/pkgs/by-name/st/sta/package.nix
@@ -3,6 +3,7 @@
   lib,
   fetchFromGitHub,
   autoreconfHook,
+  cxxtest,
 }:
 
 stdenv.mkDerivation {
@@ -18,6 +19,24 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [ autoreconfHook ];
 
+  doCheck = true;
+  nativeCheckInputs = [ cxxtest ];
+  checkInputs = [ cxxtest ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    pushd test
+
+    cxxtestgen --error-printer --have-std -o tests.cpp sta_test_1.h sta_test_2.h
+    ${stdenv.cc.targetPrefix}c++ -o tester tests.cpp
+    ./tester
+
+    popd
+
+    runHook postCheck
+  '';
+
   meta = with lib; {
     description = "Simple statistics from the command line interface (CLI), fast";
     longDescription = ''
