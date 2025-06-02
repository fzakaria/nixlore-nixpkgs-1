From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 71/99] python313Packages.python-escpos: migrate to pytest-cov-stub
Date: Mon, 02 Jun 2025 04:03:39 +0000
Message-ID: <413119.patch.125d941a86bd@nixpkgs.nixlore.dev>
In-Reply-To: <413119@nixpkgs.nixlore.dev>
References: <413119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413119/commits/125d941a86bd9132c01f75d81f1d49650538d0f9
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-escpos/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/python-escpos/default.nix b/pkgs/development/python-modules/python-escpos/default.nix
index 894d07bc0044..c778e150e666 100644
--- a/pkgs/development/python-modules/python-escpos/default.nix
+++ b/pkgs/development/python-modules/python-escpos/default.nix
@@ -21,6 +21,7 @@
 
   jaconv,
   pytestCheckHook,
+  pytest-cov-stub,
   pytest-mock,
   scripttest,
   mock,
@@ -71,10 +72,6 @@ buildPythonPackage rec {
     # force the tests to use the module in $out
     rm -r src
 
-    # disable checking coverage
-    substituteInPlace pyproject.toml \
-        --replace-fail "--cov escpos --cov-report=xml" ""
-
     # allow tests to find the cli executable
     export PATH="$out/bin:$PATH"
   '';
@@ -82,6 +79,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     jaconv
     pytestCheckHook
+    pytest-cov-stub
     pytest-mock
     scripttest
     mock
