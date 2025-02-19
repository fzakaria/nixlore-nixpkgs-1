From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] testers.testEqualArrayOrMap: switch to callPackage
Date: Wed, 19 Feb 2025 00:46:19 +0000
Message-ID: <383214.patch.12ffaa4e85fa@nixpkgs.nixlore.dev>
In-Reply-To: <383214@nixpkgs.nixlore.dev>
References: <383214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383214/commits/12ffaa4e85fa84a04375acf68090b1d6f37e7aed
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/testers/default.nix                     | 3 +--
 pkgs/build-support/testers/testEqualArrayOrMap/default.nix | 1 -
 2 files changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/build-support/testers/default.nix b/pkgs/build-support/testers/default.nix
index 7686aceddf8a..693264dd494f 100644
--- a/pkgs/build-support/testers/default.nix
+++ b/pkgs/build-support/testers/default.nix
@@ -71,8 +71,7 @@
 
   # See https://nixos.org/manual/nixpkgs/unstable/#tester-testEqualArrayOrMap
   # or doc/build-helpers/testers.chapter.md
-  # NOTE: Must be `import`-ed rather than `callPackage`-d to preserve the `override` attribute.
-  testEqualArrayOrMap = import ./testEqualArrayOrMap { inherit lib stdenvNoCC; };
+  testEqualArrayOrMap = callPackage ./testEqualArrayOrMap { };
 
   # See https://nixos.org/manual/nixpkgs/unstable/#tester-testVersion
   # or doc/build-helpers/testers.chapter.md
diff --git a/pkgs/build-support/testers/testEqualArrayOrMap/default.nix b/pkgs/build-support/testers/testEqualArrayOrMap/default.nix
index 1ac1bb42b73f..1fccacdf0c3a 100644
--- a/pkgs/build-support/testers/testEqualArrayOrMap/default.nix
+++ b/pkgs/build-support/testers/testEqualArrayOrMap/default.nix
@@ -1,4 +1,3 @@
-# NOTE: Must be `import`-ed rather than `callPackage`-d to preserve the `override` attribute.
 {
   lib,
   stdenvNoCC,
