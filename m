From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] taskflow: fix cross build
Date: Wed, 16 Apr 2025 06:24:42 +0000
Message-ID: <399081.patch.b1cca6d32e61@nixpkgs.nixlore.dev>
In-Reply-To: <399081@nixpkgs.nixlore.dev>
References: <399081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399081/commits/b1cca6d32e61058d36d028dfb6a5e78ce0fcca06
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package's CMake setup conflates building and running tests,
so we must disable test building explicitly for cross builds.
---
 pkgs/by-name/ta/taskflow/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ta/taskflow/package.nix b/pkgs/by-name/ta/taskflow/package.nix
index b445c0f03bc0..ba9f64ab671b 100644
--- a/pkgs/by-name/ta/taskflow/package.nix
+++ b/pkgs/by-name/ta/taskflow/package.nix
@@ -35,6 +35,11 @@ stdenv.mkDerivation rec {
     cmake
   ];
 
+  cmakeFlags = [
+    # building the tests implies running them in the buildPhase
+    (lib.cmakeBool "TF_BUILD_TESTS" (stdenv.buildPlatform.canExecute stdenv.hostPlatform))
+  ];
+
   doCheck = true;
 
   meta = {
