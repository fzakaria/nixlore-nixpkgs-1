From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] python311Packages.stups-zign: migrate to pytestCheckHook
Date: Tue, 06 Aug 2024 22:02:53 +0000
Message-ID: <332842.patch.549b188180c9@nixpkgs.nixlore.dev>
In-Reply-To: <332842@nixpkgs.nixlore.dev>
References: <332842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332842/commits/549b188180c9e5531de518f156d1cb1f161a3b00
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/stups-zign/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/stups-zign/default.nix b/pkgs/development/python-modules/stups-zign/default.nix
index c6fb2495dd27..fe2231660c25 100644
--- a/pkgs/development/python-modules/stups-zign/default.nix
+++ b/pkgs/development/python-modules/stups-zign/default.nix
@@ -5,8 +5,7 @@
   fetchpatch,
   stups-tokens,
   stups-cli-support,
-  pytest,
-  pytest-cov,
+  pytestCheckHook,
   isPy3k,
 }:
 
@@ -40,10 +39,7 @@ buildPythonPackage rec {
     export HOME=$TEMPDIR
   ";
 
-  nativeCheckInputs = [
-    pytest
-    pytest-cov
-  ];
+  nativeCheckInputs = [ pytestCheckHook ];
 
   meta = with lib; {
     description = "OAuth2 token management command line utility";
