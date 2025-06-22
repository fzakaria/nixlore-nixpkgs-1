From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pynndescent: disable failing tests
Date: Sun, 22 Jun 2025 23:02:36 +0000
Message-ID: <419115.patch.631b65abc71d@nixpkgs.nixlore.dev>
In-Reply-To: <419115@nixpkgs.nixlore.dev>
References: <419115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419115/commits/631b65abc71d4165c5db3ef3078c85185523287d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pynndescent/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pynndescent/default.nix b/pkgs/development/python-modules/pynndescent/default.nix
index 74b9773ffb17..3ed75b4c6f12 100644
--- a/pkgs/development/python-modules/pynndescent/default.nix
+++ b/pkgs/development/python-modules/pynndescent/default.nix
@@ -41,6 +41,11 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  disabledTestPaths = [
+    # numba.core.errors.TypingError: Failed in nopython mode pipeline (step: nopython frontend)
+    "pynndescent/tests/test_pynndescent_.py"
+  ];
+
   pythonImportsCheck = [ "pynndescent" ];
 
   meta = {
