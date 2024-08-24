From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python312Packages.openllm-core: remove
Date: Sat, 24 Aug 2024 02:48:00 +0000
Message-ID: <336924.patch.fedcafe70554@nixpkgs.nixlore.dev>
In-Reply-To: <336924@nixpkgs.nixlore.dev>
References: <336924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336924/commits/fedcafe70554ce2286890dab0a016a6c7a03d6a9
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

openllm-core has been removed, since it is abandoned due to a change in
philosophy
---
 .../python-modules/openllm-core/default.nix   | 106 ------------------
 pkgs/top-level/python-aliases.nix             |   1 +
 pkgs/top-level/python-packages.nix            |   2 -
 3 files changed, 1 insertion(+), 108 deletions(-)
 delete mode 100644 pkgs/development/python-modules/openllm-core/default.nix

diff --git a/pkgs/development/python-modules/openllm-core/default.nix b/pkgs/development/python-modules/openllm-core/default.nix
deleted file mode 100644
index 1da77dee3242..000000000000
--- a/pkgs/development/python-modules/openllm-core/default.nix
+++ /dev/null
@@ -1,106 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  pythonOlder,
-  accelerate,
-  attrs,
-  bitsandbytes,
-  bentoml,
-  cattrs,
-  click-option-group,
-  datasets,
-  deepmerge,
-  hatch-fancy-pypi-readme,
-  hatch-vcs,
-  hatchling,
-  inflection,
-  mypy-extensions,
-  orjson,
-  peft,
-  pydantic,
-  transformers,
-  typing-extensions,
-}:
-
-buildPythonPackage rec {
-  pname = "openllm-core";
-  version = "0.5.7";
-  pyproject = true;
-
-  disabled = pythonOlder "3.8";
-
-  src = fetchFromGitHub {
-    owner = "bentoml";
-    repo = "OpenLLM";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-sEZLszzoo39WUnziHGp7zWNO0YaqkXeXAoIxvyhw42w=";
-  };
-
-  sourceRoot = "${src.name}/openllm-core";
-
-
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "hatch-vcs==" "hatch-vcs>=" \
-      --replace-fail "hatchling==" "hatchling>=" \
-      --replace-fail "hatch-fancy-pypi-readme==" "hatch-fancy-pypi-readme>="
-  '';
-
-  pythonRelaxDeps = [ "cattrs" ];
-
-  build-system = [
-    hatch-fancy-pypi-readme
-    hatch-vcs
-    hatchling
-  ];
-
-  dependencies = [
-    attrs
-    cattrs
-    pydantic
-    # not listed in pyproject.toml, but required at runtime
-    click-option-group
-    deepmerge
-    inflection
-    mypy-extensions
-    orjson
-    typing-extensions
-  ];
-
-  optional-dependencies = {
-    vllm = [
-      # vllm
-    ];
-    bentoml = [ bentoml ];
-    fine-tune = [
-      accelerate
-      bitsandbytes
-      datasets
-      peft
-      transformers
-      # trl
-    ] ++ transformers.optional-dependencies.torch ++ transformers.optional-dependencies.tokenizers;
-    full =
-      with optional-dependencies;
-      (
-        vllm
-        # use absolute path to disambiguate with derivbation argument
-        ++ optional-dependencies.bentoml
-        ++ fine-tune
-      );
-  };
-
-  # there is no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "openllm_core" ];
-
-  meta = with lib; {
-    description = "Core components for OpenLLM";
-    homepage = "https://github.com/bentoml/OpenLLM/tree/main/openllm-core";
-    changelog = "https://github.com/bentoml/OpenLLM/blob/${src.rev}/CHANGELOG.md";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ natsukium ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 659ab91600d3..7d7be6829f7a 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -355,6 +355,7 @@ mapAliases ({
   openapi-schema-pydantic = throw "openapi-schema-pydantic has been removed, since it is no longer maintained"; # added 2023-10-30
   opencv3 = throw "opencv3 has been removed as it is obsolete"; # added 2023-10-12
   openllm-client = throw "openllm-client has been removed, since it is abandoned due to a change in philosophy"; # added 2024-08-24
+  openllm-core = throw "openllm-core has been removed, since it is abandoned due to a change in philosophy"; # added 2024-08-24
   opsdroid_get_image_size = opsdroid-get-image-size; # added 2023-10-16
   ordereddict = throw "ordereddict has been removed because it is only useful on unsupported python versions."; # added 2022-05-28
   pafy = throw "pafy has been removed because it is unmaintained and only a dependency of mps-youtube, itself superseded by yewtube"; # Added 2023-01-19
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 334c3966315f..78bc9c313130 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4653,8 +4653,6 @@ self: super: with self; {
 
   openllm = callPackage ../development/python-modules/openllm { };
 
-  openllm-core = callPackage ../development/python-modules/openllm-core { };
-
   openstep-parser = callPackage ../development/python-modules/openstep-parser { };
 
   openstep-plist = callPackage ../development/python-modules/openstep-plist { };
