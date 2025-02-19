From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] testers.testEqualArrayOrMap: remove unused finalAttrs
Date: Wed, 19 Feb 2025 00:46:15 +0000
Message-ID: <383214.patch.c80dc38159bc@nixpkgs.nixlore.dev>
In-Reply-To: <383214@nixpkgs.nixlore.dev>
References: <383214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383214/commits/c80dc38159bc0a86d6a0aaed143e678a379668bb
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/testers/testEqualArrayOrMap/tester.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/testers/testEqualArrayOrMap/tester.nix b/pkgs/build-support/testers/testEqualArrayOrMap/tester.nix
index 3a3a008eb82f..d72893c49bdb 100644
--- a/pkgs/build-support/testers/testEqualArrayOrMap/tester.nix
+++ b/pkgs/build-support/testers/testEqualArrayOrMap/tester.nix
@@ -15,7 +15,7 @@ let
       expectedMap ? null,
       script,
     }:
-    stdenvNoCC.mkDerivation (finalAttrs: {
+    stdenvNoCC.mkDerivation {
       __structuredAttrs = true;
       strictDeps = true;
 
@@ -32,6 +32,6 @@ let
       inherit script;
 
       buildCommandPath = ./build-command.sh;
-    });
+    };
 in
 makeOverridable testEqualArrayOrMap
