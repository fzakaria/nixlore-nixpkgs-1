From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python312Packages.manimpango: add pytest-cov-stub to nativeCheckInputs
Date: Sat, 14 Sep 2024 16:47:25 +0000
Message-ID: <341877.patch.74b5aa68dc74@nixpkgs.nixlore.dev>
In-Reply-To: <341877@nixpkgs.nixlore.dev>
References: <341877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341877/commits/74b5aa68dc7428d0f82da368343fa69b5cbbe57e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/manimpango/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/manimpango/default.nix b/pkgs/development/python-modules/manimpango/default.nix
index d16c1dd29e6f..383dfd40f327 100644
--- a/pkgs/development/python-modules/manimpango/default.nix
+++ b/pkgs/development/python-modules/manimpango/default.nix
@@ -8,6 +8,7 @@
   pango,
   cython,
   AppKit,
+  pytest-cov-stub,
   pytestCheckHook,
   pythonOlder,
 }:
@@ -35,17 +36,15 @@ buildPythonPackage rec {
     cython
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytest-cov-stub
+    pytestCheckHook
+  ];
 
   preCheck = ''
     rm -r manimpango
   '';
 
-  postPatch = ''
-    substituteInPlace setup.cfg \
-      --replace "--cov --no-cov-on-fail" ""
-  '';
-
   pythonImportsCheck = [ "manimpango" ];
 
   meta = with lib; {
