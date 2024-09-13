From: =?utf-8?q?Dani=C3=ABl_de_Kok?= <me@danieldk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.tokenizers: 0.19.1 -> 0.20.0
Date: Fri, 13 Sep 2024 19:15:22 +0000
Message-ID: <341649.patch.b46e039ad130@nixpkgs.nixlore.dev>
In-Reply-To: <341649@nixpkgs.nixlore.dev>
References: <341649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341649/commits/b46e039ad13027bf3cc42d20c8ebb968bbe994a2
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tokenizers/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/tokenizers/default.nix b/pkgs/development/python-modules/tokenizers/default.nix
index edf0c6f3784f..a251e6164699 100644
--- a/pkgs/development/python-modules/tokenizers/default.nix
+++ b/pkgs/development/python-modules/tokenizers/default.nix
@@ -127,6 +127,12 @@ buildPythonPackage rec {
     export HOME=$(mktemp -d);
   '';
 
+  pytestFlagsArray = [
+    # Specifically use `tests/`, otherwise a benchmark is picked up because it
+    # has a function called `test`.
+    "tests/"
+  ];
+
   pythonImportsCheck = [ "tokenizers" ];
 
   disabledTests = [
