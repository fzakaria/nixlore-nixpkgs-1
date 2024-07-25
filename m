From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.tempita: drop nose dependency
Date: Thu, 25 Jul 2024 21:07:38 +0000
Message-ID: <330004.patch.9c9b9321c506@nixpkgs.nixlore.dev>
In-Reply-To: <330004@nixpkgs.nixlore.dev>
References: <330004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330004/commits/9c9b9321c5063a50ff71706afa978af690a2e782
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tempita/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tempita/default.nix b/pkgs/development/python-modules/tempita/default.nix
index 718eeb93eb2d..fed56cfb8230 100644
--- a/pkgs/development/python-modules/tempita/default.nix
+++ b/pkgs/development/python-modules/tempita/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  nose,
+  pytestCheckHook,
 }:
 
 buildPythonPackage {
@@ -17,7 +17,7 @@ buildPythonPackage {
     sha256 = "0f33jjjs5rvp7ar2j6ggyfykcrsrn04jaqcq71qfvycf6b7nw3rn";
   };
 
-  buildInputs = [ nose ];
+  nativeBuildInputs = [ pytestCheckHook ];
 
   meta = {
     homepage = "https://github.com/agramfort/tempita";
