From: "Viktor Illmer" <1476338+v-ji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.atproto: init at 0.0.59
Date: Fri, 21 Feb 2025 15:53:21 +0000
Message-ID: <383978.patch.5b70ebc53679@nixpkgs.nixlore.dev>
In-Reply-To: <383978@nixpkgs.nixlore.dev>
References: <383978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383978/commits/5b70ebc536792440937593e7d036abaa09cde65a
X-GitHub-Login: v-ji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/atproto/default.nix        | 107 ++++++++++++++++++
 .../python-modules/libipld/default.nix        |   4 +-
 pkgs/top-level/python-packages.nix            |   2 +
 3 files changed, 111 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/python-modules/atproto/default.nix

diff --git a/pkgs/development/python-modules/atproto/default.nix b/pkgs/development/python-modules/atproto/default.nix
new file mode 100644
index 000000000000..63de78ae5559
--- /dev/null
+++ b/pkgs/development/python-modules/atproto/default.nix
@@ -0,0 +1,107 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  pythonOlder,
+  nix-update-script,
+
+  # build-system
+  poetry-core,
+  poetry-dynamic-versioning,
+
+  # dependencies
+  click,
+  cryptography,
+  dnspython,
+  httpx,
+  libipld,
+  pydantic,
+  typing-extensions,
+  websockets,
+
+  # nativeCheckInputs
+  pytestCheckHook,
+  pytest-asyncio,
+  coverage,
+}:
+
+buildPythonPackage rec {
+  pname = "atproto";
+  version = "0.0.59";
+  format = "pyproject";
+  disabled = pythonOlder "3.8";
+
+  # use GitHub, pypi does not include tests
+  src = fetchFromGitHub {
+    owner = "MarshalX";
+    repo = "atproto";
+    tag = "v${version}";
+    hash = "sha256-Q+ZJMbchz3u7kXAR9fJpzJd6Zdc44LkntPmEE7IeW6A=";
+  };
+
+  POETRY_DYNAMIC_VERSIONING_BYPASS = version;
+
+  build-system = [
+    poetry-core
+    poetry-dynamic-versioning
+  ];
+
+  dependencies = [
+    click
+    cryptography
+    dnspython
+    httpx
+    libipld
+    pydantic
+    typing-extensions
+    websockets
+  ];
+
+  pythonRelaxDeps = [
+    "websockets"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+    coverage
+  ];
+
+  disabledTestPaths = [
+    # the required `_PATH_TO_LEXICONS` is outside the package tree
+    "tests/test_atproto_lexicon/test_lexicon_parser.py"
+    # touches network
+    "tests/test_atproto_identity/test_atproto_data.py"
+    "tests/test_atproto_identity/test_async_atproto_data.py"
+    "tests/test_atproto_identity/test_did_resolver.py"
+    "tests/test_atproto_identity/test_async_did_resolver.py"
+    "tests/test_atproto_identity/test_did_resolver_cache.py"
+    "tests/test_atproto_identity/test_async_did_resolver_cache.py"
+    "tests/test_atproto_identity/test_handle_resolver.py"
+    "tests/test_atproto_identity/test_async_handle_resolver.py"
+    "tests/test_atproto_server/auth/test_custom_feed_auth.py"
+  ];
+
+  pythonImportsCheck = [
+    "atproto"
+    "atproto_cli"
+    "atproto_client"
+    "atproto_codegen"
+    "atproto_core"
+    "atproto_crypto"
+    "atproto_firehose"
+    "atproto_identity"
+    "atproto_lexicon"
+    "atproto_server"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "AT Protocol (Bluesky) SDK for Python";
+    homepage = "https://github.com/MarshalX/atproto";
+    changelog = "https://github.com/MarshalX/atproto/blob/v${version}/CHANGES.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ vji ];
+  };
+}
diff --git a/pkgs/development/python-modules/libipld/default.nix b/pkgs/development/python-modules/libipld/default.nix
index 0c5e8f3d2b10..a4a478104737 100644
--- a/pkgs/development/python-modules/libipld/default.nix
+++ b/pkgs/development/python-modules/libipld/default.nix
@@ -28,9 +28,9 @@ buildPythonPackage rec {
     hash = "sha256-KXB1LecOX9ysRkaQDN76oNygjbm11ZxAtUltmeO/+mQ=";
   };
 
-  cargoDeps = rustPlatform.fetchCargoTarball {
+  cargoDeps = rustPlatform.fetchCargoVendor {
     inherit src;
-    hash = "sha256-e/YydaaIJslCWxVVOicU+/wZQUNXB+CiqetCMZbJtjI=";
+    hash = "sha256-V/UGTO+VEBtv5gwKR/fZmmhbeYILsIVc7Mq/Rl6E4Dw=";
   };
 
   build-system = [
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bfcd75e8179e..bd3860325b75 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -998,6 +998,8 @@ self: super: with self; {
 
   atomman = callPackage ../development/python-modules/atomman { };
 
+  atproto = callPackage ../development/python-modules/atproto { };
+
   atpublic = callPackage ../development/python-modules/atpublic { };
 
   atsim-potentials = callPackage ../development/python-modules/atsim-potentials { };
