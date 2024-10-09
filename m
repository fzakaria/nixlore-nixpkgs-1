From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.cashews: 7.2.0 -> 7.3.2
Date: Wed, 09 Oct 2024 15:50:04 +0000
Message-ID: <347521.patch.9f25d436b6d8@nixpkgs.nixlore.dev>
In-Reply-To: <347521@nixpkgs.nixlore.dev>
References: <347521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347521/commits/9f25d436b6d8d7ccf776247704a7ffdc0ada8457
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cashews/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cashews/default.nix b/pkgs/development/python-modules/cashews/default.nix
index af6f0a3d0cef..b25a2554216a 100644
--- a/pkgs/development/python-modules/cashews/default.nix
+++ b/pkgs/development/python-modules/cashews/default.nix
@@ -12,6 +12,7 @@
   pytest-cov-stub,
   pytest-rerunfailures,
   pytestCheckHook,
+  python,
   redis,
   setuptools,
   xxhash,
@@ -19,16 +20,19 @@
 
 buildPythonPackage rec {
   pname = "cashews";
-  version = "7.2.0";
+  version = "7.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Krukov";
     repo = "cashews";
     rev = "refs/tags/${version}";
-    hash = "sha256-7T9M8ioeTjW7OmcHyxZ6awNfp9kVU8Hi+Lgy17jXxK4=";
+    hash = "sha256-mUF+y3rht4e+3qGwjRadjEU331hOkEZpknDjIlxDSzU=";
   };
 
+  # tests failed on 3.11
+  disabled = python.pythonOlder "3.12";
+
   build-system = [ setuptools ];
 
   optional-dependencies = {
