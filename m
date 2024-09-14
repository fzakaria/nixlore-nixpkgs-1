From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/15] python312Packages.langchain-standard-tests: update dependencies
Date: Sat, 14 Sep 2024 22:19:17 +0000
Message-ID: <341921.patch.a9e619e8c11e@nixpkgs.nixlore.dev>
In-Reply-To: <341921@nixpkgs.nixlore.dev>
References: <341921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341921/commits/a9e619e8c11e7556a6ccbf6a14e3c22bb45c493c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../langchain-standard-tests/default.nix             | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/langchain-standard-tests/default.nix b/pkgs/development/python-modules/langchain-standard-tests/default.nix
index 9b45f412f337..3bec0ee76be3 100644
--- a/pkgs/development/python-modules/langchain-standard-tests/default.nix
+++ b/pkgs/development/python-modules/langchain-standard-tests/default.nix
@@ -1,10 +1,19 @@
 {
   lib,
   buildPythonPackage,
+
+  # build-system
   poetry-core,
+
+  # dependencies
   httpx,
   langchain-core,
+  syrupy,
+
+  # buildInputs
   pytest,
+
+  # tests
   numpy,
   pytest-asyncio,
   pytestCheckHook,
@@ -23,8 +32,9 @@ buildPythonPackage rec {
   build-system = [ poetry-core ];
 
   dependencies = [
-    langchain-core
     httpx
+    langchain-core
+    syrupy
   ];
 
   buildInputs = [ pytest ];
