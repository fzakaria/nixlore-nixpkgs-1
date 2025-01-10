From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exo: 0-unstable-2024-12-28 -> 0.0.4-alpha
Date: Fri, 10 Jan 2025 22:10:54 +0000
Message-ID: <372766.patch.eb762d79e9ed@nixpkgs.nixlore.dev>
In-Reply-To: <372766@nixpkgs.nixlore.dev>
References: <372766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372766/commits/eb762d79e9ed0b03d0ab6966e652f23c2d45d3fc
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/exo-explore/exo/compare/a174c78004e5fc62220dd4e9734e8ad4eaa75e39...v0.0.4-alpha
---
 pkgs/by-name/ex/exo/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ex/exo/package.nix b/pkgs/by-name/ex/exo/package.nix
index 97a1de282ea3..0616a1ccea49 100644
--- a/pkgs/by-name/ex/exo/package.nix
+++ b/pkgs/by-name/ex/exo/package.nix
@@ -3,18 +3,18 @@
   stdenv,
   fetchFromGitHub,
   python3Packages,
-  unstableGitUpdater,
+  gitUpdater,
 }:
-python3Packages.buildPythonApplication {
+python3Packages.buildPythonApplication rec {
   pname = "exo";
-  version = "0-unstable-2024-12-28";
+  version = "0.0.4-alpha";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "exo-explore";
     repo = "exo";
-    rev = "a174c78004e5fc62220dd4e9734e8ad4eaa75e39";
-    hash = "sha256-q68dcAz4QPS5mSuHSlQ3BnXkPzOi+2X2XgKLZs6SKhE=";
+    tag = "v${version}";
+    hash = "sha256-tB+/MtAAyBwoculoToiUgwqHOKEOu6Ip1Jvx0+FqC8o=";
   };
 
   build-system = with python3Packages; [ setuptools ];
@@ -66,8 +66,8 @@ python3Packages.buildPythonApplication {
   doCheck = stdenv.hostPlatform.isDarwin;
 
   passthru = {
-    updateScript = unstableGitUpdater {
-      hardcodeZeroVersion = true;
+    updateScript = gitUpdater {
+      rev-prefix = "v-";
     };
   };
 
