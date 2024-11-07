From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pinocchio: 3.2.0 -> 3.3.0
Date: Thu, 07 Nov 2024 13:28:08 +0000
Message-ID: <354231.patch.c6b04cb7feae@nixpkgs.nixlore.dev>
In-Reply-To: <354231@nixpkgs.nixlore.dev>
References: <354231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354231/commits/c6b04cb7feae79541e93840f1f6a48a0f6beb4b9
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/stack-of-tasks/pinocchio/compare/v3.2.0...v3.3.0
---
 pkgs/by-name/pi/pinocchio/package.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/pi/pinocchio/package.nix b/pkgs/by-name/pi/pinocchio/package.nix
index 7284be49df7c..7b6a9048ede1 100644
--- a/pkgs/by-name/pi/pinocchio/package.nix
+++ b/pkgs/by-name/pi/pinocchio/package.nix
@@ -21,13 +21,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pinocchio";
-  version = "3.2.0";
+  version = "3.3.0";
 
   src = fetchFromGitHub {
     owner = "stack-of-tasks";
     repo = "pinocchio";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-8V+n1TwFojXKOVkGG8k9aXVadt2NBFlZKba93L+NRNU=";
+    hash = "sha256-8lRGdtN3V0pfRH3f70H8n2pt5CGQkUY1wKg9gUY0toQ=";
   };
 
   outputs = [
@@ -54,13 +54,6 @@ stdenv.mkDerivation (finalAttrs: {
     export MPLCONFIGDIR=$(mktemp -d)
   '';
 
-  # CMAKE_BUILD_TYPE defaults to Release in this package,
-  # which enable -O3, which break some tests
-  # ref. https://github.com/stack-of-tasks/pinocchio/issues/2304#issuecomment-2231018300
-  postConfigure = ''
-    substituteInPlace CMakeCache.txt --replace-fail '-O3' '-O2'
-  '';
-
   strictDeps = true;
 
   nativeBuildInputs =
