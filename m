From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python311Packages.construct: add pythonImportsCheck
Date: Thu, 16 Nov 2023 08:24:09 +0000
Message-ID: <267848.patch.e1a426b5b1e2@nixpkgs.nixlore.dev>
In-Reply-To: <267848@nixpkgs.nixlore.dev>
References: <267848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267848/commits/e1a426b5b1e2a0f057548ebb89e2d264f122591c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/construct/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/construct/default.nix b/pkgs/development/python-modules/construct/default.nix
index 65d4b68677a7..c2ebfa45abb4 100644
--- a/pkgs/development/python-modules/construct/default.nix
+++ b/pkgs/development/python-modules/construct/default.nix
@@ -24,6 +24,10 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook numpy arrow ruamel-yaml cloudpickle ];
 
+  pythonImportsCheck = [
+    "construct"
+  ];
+
   disabledTests = [ "test_benchmarks" ] ++ lib.optionals stdenv.isDarwin [ "test_multiprocessing" ];
 
   meta = with lib; {
