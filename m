From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] garble: 0.10.2 -> 0.14.2
Date: Sat, 03 May 2025 11:00:09 +0000
Message-ID: <403891.patch.732e1a2b4129@nixpkgs.nixlore.dev>
In-Reply-To: <403891@nixpkgs.nixlore.dev>
References: <403891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403891/commits/732e1a2b4129596b1804643f6001105effcba9ca
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/beanie/default.nix         | 48 +++++++++++++++++--
 .../python-modules/lazy-model/default.nix     | 41 ++++++++++++++++
 .../python-modules/polyfactory/default.nix    |  3 +-
 pkgs/top-level/python-packages.nix            |  2 +
 4 files changed, 88 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/development/python-modules/lazy-model/default.nix

diff --git a/pkgs/development/python-modules/beanie/default.nix b/pkgs/development/python-modules/beanie/default.nix
index 865e183d684d..bab0ffc8adcd 100644
--- a/pkgs/development/python-modules/beanie/default.nix
+++ b/pkgs/development/python-modules/beanie/default.nix
@@ -6,9 +6,17 @@
   pydantic,
   motor,
   click,
-toml,
-lazy-model,
-typing-extensions,
+  toml,
+  lazy-model,
+  typing-extensions,
+  pytestCheckHook,
+  pydantic-settings,
+  pytest-cov-stub,
+  asgi-lifespan,
+  email-validator,
+  httpx,
+fastapi,
+pytest-asyncio,
 }:
 
 buildPythonPackage rec {
@@ -24,9 +32,39 @@ buildPythonPackage rec {
     owner = "BeanieODM";
     repo = "beanie";
     tag = version;
-    hash = "";
+    hash = "sha256-Q/OlBWC2cY59VuzFtuy+Y+nhqptIttX+kPZFFULKD28=";
   };
 
-  dependencies =[pydantic motor click toml lazy-model typing-extensions];
+  dependencies = [
+    pydantic
+    motor
+    click
+    toml
+    lazy-model
+    typing-extensions
+    pydantic-settings
+    asgi-lifespan
+    email-validator
+    httpx
+    fastapi
+  ];
+
+  pythonRelaxDeps = [
+    "lazy-model"
+  ];
 
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov-stub
+    pytest-asyncio
+  ];
+
+  meta = {
+    description = "Asynchronous Python ODM for MongoDB";
+    maintainers = with lib.maintainers; [ bot-wxt1221 ];
+    platforms = lib.platforms.unix;
+    changelog = "https://github.com/BeanieODM/beanie/releases/tag/${version}";
+    homepage = "https://beanie-odm.dev/";
+    license = lib.licenses.asl20;
+  };
 }
diff --git a/pkgs/development/python-modules/lazy-model/default.nix b/pkgs/development/python-modules/lazy-model/default.nix
new file mode 100644
index 000000000000..eb503c98d1a0
--- /dev/null
+++ b/pkgs/development/python-modules/lazy-model/default.nix
@@ -0,0 +1,41 @@
+{
+  buildPythonPackage,
+  lib,
+  fetchFromGitHub,
+  pytestCheckHook,
+  pydantic,
+  poetry-core,
+}:
+
+buildPythonPackage rec {
+  pname = "lazy-model";
+  version = "0.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "BeanieODM";
+    repo = "lazy_model";
+    tag = "v${version}";
+    hash = "sha256-9ap/iKw7miRo8ZEb5qWCHuRQfOm+HUdu93nzi6P6Eow=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  dependencies = [
+    pydantic
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "Lazy parsing for Pydantic models";
+    maintainers = with lib.maintainers;[ bot-wxt1221 ];
+    homepage = "https://pypi.org/project/lazy-model/#description";
+    platforms = lib.platforms.unix;
+    license = lib.licenses.asl20;
+  };
+}
diff --git a/pkgs/development/python-modules/polyfactory/default.nix b/pkgs/development/python-modules/polyfactory/default.nix
index a2d7ea479114..b0b609650623 100644
--- a/pkgs/development/python-modules/polyfactory/default.nix
+++ b/pkgs/development/python-modules/polyfactory/default.nix
@@ -14,7 +14,7 @@
   pydantic,
   pytestCheckHook,
   email-validator,
-  pytest-lazy-fixtures,
+  beanie,
 }:
 
 buildPythonPackage rec {
@@ -41,6 +41,7 @@ buildPythonPackage rec {
     pymongo
     aiosqlite
     email-validator
+    beanie
   ];
 
   nativeCheckInputs = [
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index be9f2b71bf05..1ab7ee3318e6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7633,6 +7633,8 @@ self: super: with self; {
 
   lazy-loader = callPackage ../development/python-modules/lazy-loader { };
 
+  lazy-model = callPackage ../development/python-modules/lazy-model { };
+
   lazy-object-proxy = callPackage ../development/python-modules/lazy-object-proxy { };
 
   lc7001 = callPackage ../development/python-modules/lc7001 { };
