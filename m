From: "Tommimon" <37435103+Tommimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Add checkPhase
Date: Sun, 01 Jun 2025 09:01:40 +0000
Message-ID: <412879.patch.e0dd82d939fb@nixpkgs.nixlore.dev>
In-Reply-To: <412879@nixpkgs.nixlore.dev>
References: <412879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412879/commits/e0dd82d939fb7babf4ec1aae60e04cc9f28f6ca6
X-GitHub-Login: Tommimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/modularcalculator/default.nix            | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/modularcalculator/default.nix b/pkgs/development/python-modules/modularcalculator/default.nix
index 98ec1b105d62..8fa842c828d5 100644
--- a/pkgs/development/python-modules/modularcalculator/default.nix
+++ b/pkgs/development/python-modules/modularcalculator/default.nix
@@ -5,7 +5,7 @@
   fetchpatch,
   setuptools,
   strct,
-  pytestCheckHook,
+  python,
   pyyaml,
   scipy,
 }:
@@ -32,6 +32,10 @@ buildPythonPackage rec {
     strct
   ];
 
+  checkPhase = ''
+    PYTHONPATH=$PYTHONPATH:$PWD ${python.interpreter} tests/tests.py
+  '';
+
   meta = {
     description = "Powerful modular calculator engine";
     homepage = "https://github.com/JordanL2/ModularCalculator";
