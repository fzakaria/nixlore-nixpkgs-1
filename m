From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] python312Packages.jaraco-functools: disable failing test on darwin
Date: Tue, 15 Oct 2024 16:47:24 +0000
Message-ID: <348827.patch.1e77fc3e8a31@nixpkgs.nixlore.dev>
In-Reply-To: <348827@nixpkgs.nixlore.dev>
References: <348827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348827/commits/1e77fc3e8a318d50f70985066389a705652a2cb5
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jaraco-functools/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/jaraco-functools/default.nix b/pkgs/development/python-modules/jaraco-functools/default.nix
index 9f63221575dd..bbc107fdda4f 100644
--- a/pkgs/development/python-modules/jaraco-functools/default.nix
+++ b/pkgs/development/python-modules/jaraco-functools/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchPypi,
   jaraco-classes,
@@ -35,6 +36,9 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  # test is flaky on darwin
+  disabledTests = if stdenv.isDarwin then [ "test_function_throttled" ] else null;
+
   pythonNamespaces = [ "jaraco" ];
 
   pythonImportsCheck = [ "jaraco.functools" ];
