From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] primecount: updateScript + tests
Date: Fri, 02 Aug 2024 16:38:14 +0000
Message-ID: <331815.patch.7e62438a95cf@nixpkgs.nixlore.dev>
In-Reply-To: <331815@nixpkgs.nixlore.dev>
References: <331815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331815/commits/7e62438a95cf2adf12d535ad6675566b7f23049d
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/primecount/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/pr/primecount/package.nix b/pkgs/by-name/pr/primecount/package.nix
index 251452f2f3b5..db337c8902db 100644
--- a/pkgs/by-name/pr/primecount/package.nix
+++ b/pkgs/by-name/pr/primecount/package.nix
@@ -2,6 +2,7 @@
   lib,
   cmake,
   fetchFromGitHub,
+  gitUpdater,
   primesieve,
   stdenv,
 }:
@@ -38,6 +39,13 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "BUILD_TESTS" true)
   ];
 
+  passthru = {
+    tests = {
+      inherit primesieve; # dependency
+    };
+    updateScript = gitUpdater { rev-prefix = "v"; };
+  };
+
   meta = {
     homepage = "https://github.com/kimwalisch/primecount";
     description = "Fast prime counting function implementations";
