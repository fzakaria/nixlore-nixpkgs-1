From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] vigra: run upstream tests as tests.check
Date: Sun, 26 Jan 2025 23:16:14 +0000
Message-ID: <377159.patch.d5812ee23c0d@nixpkgs.nixlore.dev>
In-Reply-To: <377159@nixpkgs.nixlore.dev>
References: <377159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377159/commits/d5812ee23c0d0be2dd566017b90779a82026dd11
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4d356df875abb0be8cd7297773d48933bc26186d)
---
 pkgs/development/libraries/vigra/default.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/libraries/vigra/default.nix b/pkgs/development/libraries/vigra/default.nix
index d500cc7579d7..b3b4ef750890 100644
--- a/pkgs/development/libraries/vigra/default.nix
+++ b/pkgs/development/libraries/vigra/default.nix
@@ -41,6 +41,11 @@ stdenv.mkDerivation (finalAttrs: {
     python
   ];
 
+  postPatch = ''
+    chmod +x config/run_test.sh.in
+    patchShebangs --build config/run_test.sh.in
+  '';
+
   cmakeFlags =
     [
       "-DWITH_OPENEXR=1"
@@ -53,6 +58,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  passthru = {
+    tests = {
+      check = finalAttrs.finalPackage.overrideAttrs (previousAttrs: {
+        doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+      });
+    };
+  };
+
   meta = with lib; {
     description = "Novel computer vision C++ library with customizable algorithms and data structures";
     mainProgram = "vigra-config";
