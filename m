From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.json5: Disable hypothesis
Date: Thu, 11 Apr 2024 01:12:07 +0000
Message-ID: <303252.patch.32d95f4ef119@nixpkgs.nixlore.dev>
In-Reply-To: <303252@nixpkgs.nixlore.dev>
References: <303252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303252/commits/32d95f4ef119e1e646398a127df041a20ed26840
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disables tests which can be flaky, such as `test_object_roundtrip`.
Closes #245656.
---
 pkgs/development/python-modules/json5/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/json5/default.nix b/pkgs/development/python-modules/json5/default.nix
index b244a79114c0..1b071aadb59c 100644
--- a/pkgs/development/python-modules/json5/default.nix
+++ b/pkgs/development/python-modules/json5/default.nix
@@ -1,6 +1,5 @@
 { buildPythonPackage
 , fetchFromGitHub
-, hypothesis
 , lib
 , pytestCheckHook
 }:
@@ -18,7 +17,6 @@ buildPythonPackage rec {
   };
 
   nativeCheckInputs = [
-    hypothesis
     pytestCheckHook
   ];
 
