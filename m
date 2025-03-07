From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] python313Packages.pytest-unordered: 0.5.2 -> 0.6.1
Date: Fri, 07 Mar 2025 09:58:22 +0000
Message-ID: <387840.patch.16a21bbb5e49@nixpkgs.nixlore.dev>
In-Reply-To: <387840@nixpkgs.nixlore.dev>
References: <387840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387840/commits/16a21bbb5e49287df6abc69ca5951fc941447636
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/utapyngo/pytest-unordered/blob/v0.6.1/CHANGELOG.md
---
 .../python-modules/pytest-unordered/default.nix  | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-unordered/default.nix b/pkgs/development/python-modules/pytest-unordered/default.nix
index 4057319ff1e8..dc5aacf40ce2 100644
--- a/pkgs/development/python-modules/pytest-unordered/default.nix
+++ b/pkgs/development/python-modules/pytest-unordered/default.nix
@@ -2,27 +2,31 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
+  mock,
   pytest,
-  pytest7CheckHook,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "pytest-unordered";
-  version = "0.5.2";
-  format = "setuptools";
+  version = "0.6.1";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "utapyngo";
     repo = "pytest-unordered";
     tag = "v${version}";
-    hash = "sha256-51UJjnGBO7qBvQlY8F0B29n8+EO2aa3DF3WOwcjZzSo=";
+    hash = "sha256-nANsX28+G8jcSe8X0dB6Tu3HYHd9ebGkh1AUx8Xq8HM=";
   };
 
+  build-system = [ setuptools ];
+
   buildInputs = [ pytest ];
 
   nativeCheckInputs = [
-    # https://github.com/utapyngo/pytest-unordered/issues/15
-    pytest7CheckHook
+    mock
+    pytestCheckHook
   ];
 
   pythonImportsCheck = [ "pytest_unordered" ];
