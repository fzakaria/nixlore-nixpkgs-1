From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.banks: init at 2.1.0
Date: Sat, 29 Mar 2025 12:55:04 +0000
Message-ID: <394312.patch.6d7d068c8e5c@nixpkgs.nixlore.dev>
In-Reply-To: <394312@nixpkgs.nixlore.dev>
References: <394312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394312/commits/6d7d068c8e5c15c6731301b03ef0fac361b29028
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Module that provides tools and functions to build prompts text and
chat messages from generic blueprints

https://github.com/masci/banks
---
 .../python-modules/banks/default.nix          | 65 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/development/python-modules/banks/default.nix

diff --git a/pkgs/development/python-modules/banks/default.nix b/pkgs/development/python-modules/banks/default.nix
new file mode 100644
index 000000000000..41953bc05bc4
--- /dev/null
+++ b/pkgs/development/python-modules/banks/default.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  buildPythonPackage,
+  cacert,
+  deprecated,
+  eval-type-backport,
+  fetchFromGitHub,
+  griffe,
+  hatchling,
+  jinja2,
+  litellm,
+  platformdirs,
+  pydantic,
+  pytest-asyncio,
+  pytestCheckHook,
+  redis,
+}:
+
+buildPythonPackage rec {
+  pname = "banks";
+  version = "2.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "masci";
+    repo = "banks";
+    tag = "v${version}";
+    hash = "sha256-RaUDmJfSn8lSBNY/iOPCynRYW2KINgf4K/0O+0niIqk=";
+  };
+
+  SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    deprecated
+    eval-type-backport
+    griffe
+    jinja2
+    platformdirs
+    pydantic
+  ];
+
+  optional-dependencies = {
+    all = [
+      litellm
+      redis
+    ];
+  };
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ] ++ lib.flatten (builtins.attrValues optional-dependencies);
+
+  pythonImportsCheck = [ "banks" ];
+
+  meta = {
+    description = "Module that provides tools and functions to build prompts text and chat messages from generic blueprints";
+    homepage = "https://github.com/masci/banks";
+    changelog = "https://github.com/masci/banks/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7bbe3d2458cf..f96f1d5e9808 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1606,6 +1606,8 @@ self: super: with self; {
 
   bangla = callPackage ../development/python-modules/bangla { };
 
+  banks = callPackage ../development/python-modules/banks { };
+
   bap = callPackage ../development/python-modules/bap {
     inherit (pkgs.ocaml-ng.ocamlPackages_4_14) bap;
   };
