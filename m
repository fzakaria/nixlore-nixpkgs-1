From: "Hugo Herter" <git@hugoherter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python312Packages.tyro: init at 0.9.19
Date: Mon, 10 Mar 2025 16:13:40 +0000
Message-ID: <388735.patch.4dfea7e0c0a4@nixpkgs.nixlore.dev>
In-Reply-To: <388735@nixpkgs.nixlore.dev>
References: <388735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388735/commits/4dfea7e0c0a40a0b7e891ea148968ea01e145599
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Gaétan Lepage <33058747+GaetanLepage@users.noreply.github.com>
Co-authored-by: OTABI Tomoya <tomoya.otabi@gmail.com>
---
 .../python-modules/tyro/default.nix           | 69 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 71 insertions(+)
 create mode 100644 pkgs/development/python-modules/tyro/default.nix

diff --git a/pkgs/development/python-modules/tyro/default.nix b/pkgs/development/python-modules/tyro/default.nix
new file mode 100644
index 000000000000..c0d4ccddee26
--- /dev/null
+++ b/pkgs/development/python-modules/tyro/default.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  hatchling,
+
+  # dependencies
+  docstring-parser,
+  rich,
+  shtab,
+  typeguard,
+  typing-extensions,
+
+  # tests
+  attrs,
+  flax,
+  jax,
+  ml-collections,
+  omegaconf,
+  pydantic,
+  pytestCheckHook,
+  torch,
+}:
+
+buildPythonPackage rec {
+  pname = "tyro";
+  version = "0.9.19";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "brentyi";
+    repo = "tyro";
+    tag = "v${version}";
+    hash = "sha256-A1Vplc84Xy8TufqmklPUzIdgiPpFcIjqV0eUgdKmYRM=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    docstring-parser
+    rich
+    shtab
+    typeguard
+    typing-extensions
+  ];
+
+  nativeCheckInputs = [
+    attrs
+    flax
+    jax
+    ml-collections
+    omegaconf
+    pydantic
+    pytestCheckHook
+    torch
+  ];
+
+  pythonImportsCheck = [ "tyro" ];
+
+  meta = {
+    description = "CLI interfaces & config objects, from types";
+    homepage = "https://github.com/brentyi/tyro";
+    changelog = "https://github.com/brentyi/tyro/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hoh ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7bb745602db0..10acc3e55614 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18277,6 +18277,8 @@ self: super: with self; {
 
   typst = callPackage ../development/python-modules/typst { };
 
+  tyro = callPackage ../development/python-modules/tyro { };
+
   tzdata = callPackage ../development/python-modules/tzdata { };
 
   tzlocal = callPackage ../development/python-modules/tzlocal { };
