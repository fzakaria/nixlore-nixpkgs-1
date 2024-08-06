From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] python311Packages.stups-tokens: migrate to pytestCheckHook
Date: Tue, 06 Aug 2024 22:02:52 +0000
Message-ID: <332842.patch.1e0222118acc@nixpkgs.nixlore.dev>
In-Reply-To: <332842@nixpkgs.nixlore.dev>
References: <332842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332842/commits/1e0222118acc4ad5ad8abcb8f8afd6d29fc7fec2
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/stups-tokens/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/stups-tokens/default.nix b/pkgs/development/python-modules/stups-tokens/default.nix
index 6201fa99cab3..10aa2d0c8616 100644
--- a/pkgs/development/python-modules/stups-tokens/default.nix
+++ b/pkgs/development/python-modules/stups-tokens/default.nix
@@ -4,8 +4,7 @@
   buildPythonPackage,
   requests,
   mock,
-  pytest,
-  pytest-cov,
+  pytestCheckHook,
   isPy3k,
 }:
 
@@ -26,8 +25,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     mock
-    pytest
-    pytest-cov
+    pytestCheckHook
   ];
 
   meta = with lib; {
