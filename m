From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 80/96] python313Packages.aiortsp: disable blocking tests
Date: Wed, 05 Feb 2025 19:51:59 +0000
Message-ID: <379685.patch.d625bf6357c4@nixpkgs.nixlore.dev>
In-Reply-To: <379685@nixpkgs.nixlore.dev>
References: <379685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379685/commits/d625bf6357c40bd3ed8bdb753f087c2ece12d48c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiortsp/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/aiortsp/default.nix b/pkgs/development/python-modules/aiortsp/default.nix
index b55813c468b4..1b055e92b8e2 100644
--- a/pkgs/development/python-modules/aiortsp/default.nix
+++ b/pkgs/development/python-modules/aiortsp/default.nix
@@ -37,6 +37,11 @@ buildPythonPackage rec {
     pytest-asyncio
   ];
 
+  disabledTestPaths = [
+    # these tests get stuck, could be pytest-asyncio compat issue
+    "tests/test_connection.py"
+  ];
+
   pythonImportsCheck = [ "aiortsp" ];
 
   meta = with lib; {
