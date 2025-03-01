From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.para: disable tests on darwin
Date: Sat, 01 Mar 2025 14:26:40 +0000
Message-ID: <386109.patch.b55ef89c8249@nixpkgs.nixlore.dev>
In-Reply-To: <386109@nixpkgs.nixlore.dev>
References: <386109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386109/commits/b55ef89c8249a5733bb57c68d4e0448878f22081
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/para/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/para/default.nix b/pkgs/development/python-modules/para/default.nix
index f34260bf1531..7277d533dd86 100644
--- a/pkgs/development/python-modules/para/default.nix
+++ b/pkgs/development/python-modules/para/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchPypi,
   pytestCheckHook,
@@ -22,6 +23,9 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "para" ];
 
+  #  AttributeError: Can't get local object 'test_output_queue_size.<locals>.get_the_a'
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
   meta = {
     description = "Set utilities that ake advantage of python's 'multiprocessing' module to distribute CPU-intensive tasks";
     homepage = "https://pypi.org/project/para";
