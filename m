From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.pytest-playwright: refactor
Date: Sun, 14 Jul 2024 06:58:50 +0000
Message-ID: <327036.patch.84f6691006f7@nixpkgs.nixlore.dev>
In-Reply-To: <327036@nixpkgs.nixlore.dev>
References: <327036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327036/commits/84f6691006f744dd8825309df40e81300d2a9a85
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-playwright/default.nix     | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-playwright/default.nix b/pkgs/development/python-modules/pytest-playwright/default.nix
index 57a4ab0b33ba..b137ba91e2d9 100644
--- a/pkgs/development/python-modules/pytest-playwright/default.nix
+++ b/pkgs/development/python-modules/pytest-playwright/default.nix
@@ -6,17 +6,16 @@
   playwright-driver,
   pytest,
   pytest-base-url,
-  pytestCheckHook,
   python-slugify,
   pythonOlder,
+  setuptools,
   setuptools-scm,
-  django,
 }:
 
 buildPythonPackage rec {
   pname = "pytest-playwright";
   version = "0.5.1";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
@@ -27,11 +26,14 @@ buildPythonPackage rec {
     hash = "sha256-s+0kk9kmMctPCKFd5rbdEwGgfHKYRvKq0rY9eosifCU=";
   };
 
-  nativeBuildInputs = [ setuptools-scm ];
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
 
   buildInputs = [ pytest ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     playwright
     pytest-base-url
     python-slugify
