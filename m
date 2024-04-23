From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 71/71] wip
Date: Tue, 23 Apr 2024 03:55:23 +0000
Message-ID: <306172.patch.71ebe676ff17@nixpkgs.nixlore.dev>
In-Reply-To: <306172@nixpkgs.nixlore.dev>
References: <306172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306172/commits/71ebe676ff17886dd14450d63e1d1f0eb4b6e274
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../scripts/cuda/00-regen-manifest-hashes.sh  |  15 +
 maintainers/scripts/cuda/01-copy-manifests.sh |  15 +
 pkgs/by-name/cu/cuda-redist-index/package.nix |   3 +-
 pkgs/by-name/cu/cuda-redist-lib/.gitignore    |   2 -
 pkgs/by-name/cu/cuda-redist-lib/README.md     |  30 --
 .../cuda_redist_lib/__init__.py               |   0
 .../cuda_redist_lib/__main__.py               |  40 ---
 .../cuda_redist_lib/extra_pydantic.py         | 108 -------
 .../cuda_redist_lib/extra_types.py            | 146 ---------
 .../cuda-redist-lib/cuda_redist_lib/index.py  | 166 ----------
 .../cuda-redist-lib/cuda_redist_lib/logger.py |  26 --
 .../cuda_redist_lib/manifest.py               | 278 ----------------
 .../cuda-redist-lib/cuda_redist_lib/py.typed  |   0
 .../cuda_redist_lib/utilities.py              |  34 --
 pkgs/by-name/cu/cuda-redist-lib/package.nix   |  88 ------
 .../by-name/cu/cuda-redist-lib/pyproject.toml |  41 ---
 .../cu/cuda-redist-lib/tensorrt/README.md     |  28 --
 .../cu/cuda-redist-lib/tensorrt/helper.sh     | 127 --------
 .../tensorrt/redistrib_10.0.1.json            |  55 ----
 .../tensorrt/redistrib_10.1.0.json            |  55 ----
 .../tensorrt/redistrib_10.2.0.json            |  47 ---
 .../tensorrt/redistrib_10.3.0.json            |  55 ----
 .../tensorrt/redistrib_10.4.0.json            |  55 ----
 .../redist-index/data/default.nix             |  39 ++-
 .../redist-index/data/manifest-hashes.json    | 116 +++++++
 .../python-modules/cuda-redist-lib/.gitignore |   2 +
 .../python-modules/cuda-redist-lib/README.md  |  30 ++
 .../cuda_redist_lib/__init__.py               |   0
 .../cuda_redist_lib/cmd/__init__.py           |   0
 .../mk_index_of_sha256_and_relative_path.py   |  55 ++++
 .../cmd/regen_manifest_hashes.py              |  52 +++
 .../cuda_redist_lib/extra_pydantic.py         | 108 +++++++
 .../cuda_redist_lib/extra_types.py            | 146 +++++++++
 .../cuda-redist-lib/cuda_redist_lib/index.py  | 182 +++++++++++
 .../cuda-redist-lib/cuda_redist_lib/logger.py |  26 ++
 .../cuda_redist_lib/manifest.py               | 298 ++++++++++++++++++
 .../cuda-redist-lib/cuda_redist_lib/py.typed  |   0
 .../cuda_redist_lib/utilities.py              |  45 +++
 .../cuda-redist-lib/default.nix               |  76 +++++
 .../cuda-redist-lib/pyproject.toml            |  42 +++
 .../cuda-redist-lib/tensorrt/README.md        |  28 ++
 .../cuda-redist-lib/tensorrt/helper.sh        | 127 ++++++++
 .../tensorrt/redistrib_10.0.1.json            |  55 ++++
 .../tensorrt/redistrib_10.1.0.json            |  55 ++++
 .../tensorrt/redistrib_10.2.0.json            |  47 +++
 .../tensorrt/redistrib_10.3.0.json            |  55 ++++
 .../tensorrt/redistrib_10.4.0.json            |  55 ++++
 pkgs/top-level/python-packages.nix            |   2 +
 48 files changed, 1670 insertions(+), 1385 deletions(-)
 create mode 100755 maintainers/scripts/cuda/00-regen-manifest-hashes.sh
 create mode 100755 maintainers/scripts/cuda/01-copy-manifests.sh
 delete mode 100644 pkgs/by-name/cu/cuda-redist-lib/.gitignore
 delete mode 100644 pkgs/by-name/cu/cuda-redist-lib/README.md
 delete mode 100644 pkgs/by-name/cu/cuda-redist-lib/cuda_redist_lib/__init__.py
 delete mode 100644 pkgs/by-name/cu/cuda-redist-lib/cuda_redist_lib/__main__.py
 delete mode 100644 pkgs/by-name/cu/cuda-redist-lib/cuda_redist_lib/extra_pydantic.py
 delete mode 100644 pkgs/by-name/cu/cuda-redist-lib/cuda_redist_lib/extra_types.py
 delete mode 100644 pkgs/by-name/cu/cuda-redist-lib/cuda_redist_lib/index.py
 delete mode 100644 pkgs/by-name/cu/cuda-redist-lib/cuda_redist_lib/logger.py
 delete mode 100644 pkgs/by-name/cu/cuda-redist-lib/cuda_redist_lib/manifest.py
 delete mode 100644 pkgs/by-name/cu/cuda-redist-lib/cuda_redist_lib/py.typed
 delete mode 100644 pkgs/by-name/cu/cuda-redist-lib/cuda_redist_lib/utilities.py
 delete mode 100644 pkgs/by-name/cu/cuda-redist-lib/package.nix
 delete mode 100644 pkgs/by-name/cu/cuda-redist-lib/pyproject.toml
 delete mode 100644 pkgs/by-name/cu/cuda-redist-lib/tensorrt/README.md
 delete mode 100755 pkgs/by-name/cu/cuda-redist-lib/tensorrt/helper.sh
 delete mode 100644 pkgs/by-name/cu/cuda-redist-lib/tensorrt/redistrib_10.0.1.json
 delete mode 100644 pkgs/by-name/cu/cuda-redist-lib/tensorrt/redistrib_10.1.0.json
 delete mode 100644 pkgs/by-name/cu/cuda-redist-lib/tensorrt/redistrib_10.2.0.json
 delete mode 100644 pkgs/by-name/cu/cuda-redist-lib/tensorrt/redistrib_10.3.0.json
 delete mode 100644 pkgs/by-name/cu/cuda-redist-lib/tensorrt/redistrib_10.4.0.json
 create mode 100644 pkgs/development/cuda-modules/redist-index/data/manifest-hashes.json
 create mode 100644 pkgs/development/python-modules/cuda-redist-lib/.gitignore
 create mode 100644 pkgs/development/python-modules/cuda-redist-lib/README.md
 create mode 100644 pkgs/development/python-modules/cuda-redist-lib/cuda_redist_lib/__init__.py
 create mode 100644 pkgs/development/python-modules/cuda-redist-lib/cuda_redist_lib/cmd/__init__.py
 create mode 100644 pkgs/development/python-modules/cuda-redist-lib/cuda_redist_lib/cmd/mk_index_of_sha256_and_relative_path.py
 create mode 100644 pkgs/development/python-modules/cuda-redist-lib/cuda_redist_lib/cmd/regen_manifest_hashes.py
 create mode 100644 pkgs/development/python-modules/cuda-redist-lib/cuda_redist_lib/extra_pydantic.py
 create mode 100644 pkgs/development/python-modules/cuda-redist-lib/cuda_redist_lib/extra_types.py
 create mode 100644 pkgs/development/python-modules/cuda-redist-lib/cuda_redist_lib/index.py
 create mode 100644 pkgs/development/python-modules/cuda-redist-lib/cuda_redist_lib/logger.py
 create mode 100644 pkgs/development/python-modules/cuda-redist-lib/cuda_redist_lib/manifest.py
 create mode 100644 pkgs/development/python-modules/cuda-redist-lib/cuda_redist_lib/py.typed
 create mode 100644 pkgs/development/python-modules/cuda-redist-lib/cuda_redist_lib/utilities.py
 create mode 100644 pkgs/development/python-modules/cuda-redist-lib/default.nix
 create mode 100644 pkgs/development/python-modules/cuda-redist-lib/pyproject.toml
 create mode 100644 pkgs/development/python-modules/cuda-redist-lib/tensorrt/README.md
 create mode 100755 pkgs/development/python-modules/cuda-redist-lib/tensorrt/helper.sh
 create mode 100644 pkgs/development/python-modules/cuda-redist-lib/tensorrt/redistrib_10.0.1.json
 create mode 100644 pkgs/development/python-modules/cuda-redist-lib/tensorrt/redistrib_10.1.0.json
 create mode 100644 pkgs/development/python-modules/cuda-redist-lib/tensorrt/redistrib_10.2.0.json
 create mode 100644 pkgs/development/python-modules/cuda-redist-lib/tensorrt/redistrib_10.3.0.json
 create mode 100644 pkgs/development/python-modules/cuda-redist-lib/tensorrt/redistrib_10.4.0.json

diff --git a/maintainers/scripts/cuda/00-regen-manifest-hashes.sh b/maintainers/scripts/cuda/00-regen-manifest-hashes.sh
new file mode 100755
index 000000000000..cb4774ed7649
--- /dev/null
+++ b/maintainers/scripts/cuda/00-regen-manifest-hashes.sh
@@ -0,0 +1,15 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -I nixpkgs=. -i bash -p "python312.withPackages(ps: with ps; [ cuda-redist-lib ])"
+# shellcheck shell=bash
+
+set -euo pipefail
+
+trace() { echo >&2 "$@"; }
+
+trace "Regenerating hashes for CUDA manifest files"
+
+regen-manifest-hashes \
+    --tensorrt-manifest-dir "./pkgs/development/python-modules/cuda-redist-lib/tensorrt" \
+    --output "./pkgs/development/cuda-modules/redist-index/data/manifest-hashes.json"
+
+trace "Done!"
\ No newline at end of file
diff --git a/maintainers/scripts/cuda/01-copy-manifests.sh b/maintainers/scripts/cuda/01-copy-manifests.sh
new file mode 100755
index 000000000000..05fd0e9f4037
--- /dev/null
+++ b/maintainers/scripts/cuda/01-copy-manifests.sh
@@ -0,0 +1,15 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -I nixpkgs=. -i bash -p "python312.withPackages(ps: with ps; [ cuda-redist-lib ])"
+# shellcheck shell=bash
+
+set -euo pipefail
+
+trace() { echo >&2 "$@"; }
+
+trace "Copying manifest files to tree"
+
+export TENSORRT_MANIFEST_DIR="./pkgs/development/python-modules/cuda-redist-lib/tensorrt"
+export MANIFEST_HASHES_JSON_PATH="./pkgs/development/cuda-modules/redist-index/data/manifest-hashes.json"
+regen-manifest-hashes
+
+trace "Done!"
\ No newline at end of file
diff --git a/pkgs/by-name/cu/cuda-redist-index/package.nix b/pkgs/by-name/cu/cuda-redist-index/package.nix
index a1d61e10bae3..78a145001bee 100644
--- a/pkgs/by-name/cu/cuda-redist-index/package.nix
+++ b/pkgs/by-name/cu/cuda-redist-index/package.nix
@@ -4,6 +4,7 @@
   jq,
   lib,
   nixVersions,
+  path,
   pkgs,
   srcOnly,
   writers,
@@ -17,7 +18,7 @@ let
 
   storePathOf =
     let
-      nixpkgsRootInStore = ../../../..;
+      nixpkgsRootInStore = path;
     in
     # NOTE: Since nixpkgsRootInStore is an actual Path, we need to make sure we concatenate the directory separator
     # with the stringified `path` argument before concatenating it with nixpkgsRootInStore.
diff --git a/pkgs/by-name/cu/cuda-redist-lib/.gitignore b/pkgs/by-name/cu/cuda-redist-lib/.gitignore
deleted file mode 100644
index 95cbd0f0a2c9..000000000000
--- a/pkgs/by-name/cu/cuda-redist-lib/.gitignore
+++ /dev/null
@@ -1,2 +0,0 @@
-.ruff_cache
-__pycache__
\ No newline at end of file
diff --git a/pkgs/by-name/cu/cuda-redist-lib/README.md b/pkgs/by-name/cu/cuda-redist-lib/README.md
deleted file mode 100644
index 326f8075a658..000000000000
--- a/pkgs/by-name/cu/cuda-redist-lib/README.md
+++ /dev/null
@@ -1,30 +0,0 @@
-# `cuda-redist-lib`
-
-## Roadmap
-
-- \[ \] Improve dependency resolution by being less strict with versions.
-- \[ \] Further documentation.
-- \[ \] Test cases.
-
-## Overview
-
-This package provides library functions which help maintain the CUDA redistributable packages in Nixpkgs. It is meant to be used as part of the process of updating the manifests or supported CUDA versions in Nixpkgs. It is not meant to be used directly by users.
-
-### `mk-index-of-sha256-and-relative-path`
-
-Available as the default executable of `cuda-redist-lib`, the `mk-index-of-sha256-and-relative-path` script retrieves and processes the manifests from NVIDIA's website. 
-
-> [!Note]
->
-> The `tensorrt` directory contains hand-made manifests meant to mimic the structure of NVIDIA's manifests for their other redistributables. They add TensorRT to the generated index.
-
-The result is a deeply-nested JSON object where the keys are various fields, and the leaves of the tree are the SRI hashes of the tarballs and the relative path to the tarball, if we cannot reconstruct it from the context of the tree. The result is written to `pkgs/development/cuda-modules/redist-index/data/indices/sha256-and-relative-path.json`, as is required by the `mk-index-of-package-info` script packaged in `pkgs/by-name/cu/cuda-redist-index`. 
-
-## Usage
-
-Make or update the indices with (from the root directory of Nixpkgs):
-
-```bash
-nix run --builders "" --offline -L .#cuda-redist-lib
-git add pkgs/development/cuda-modules/redist-index/data/indices/sha256-and-relative-path.json
-```
diff --git a/pkgs/by-name/cu/cuda-redist-lib/cuda_redist_lib/__init__.py b/pkgs/by-name/cu/cuda-redist-lib/cuda_redist_lib/__init__.py
deleted file mode 100644
index e69de29bb2d1..000000000000
diff --git a/pkgs/by-name/cu/cuda-redist-lib/cuda_redist_lib/__main__.py b/pkgs/by-name/cu/cuda-redist-lib/cuda_redist_lib/__main__.py
deleted file mode 100644
index dec1e99fe7f2..000000000000
--- a/pkgs/by-name/cu/cuda-redist-lib/cuda_redist_lib/__main__.py
+++ /dev/null
@@ -1,40 +0,0 @@
-import json
-import os
-from pathlib import Path
-
-from cuda_redist_lib.index import mk_index
-
-
-def main() -> None:
-    TENSORRT_MANIFEST_DIR: None | str = os.getenv("TENSORRT_MANIFEST_DIR", None)
-    if not TENSORRT_MANIFEST_DIR:
-        raise ValueError("TENSORRT_MANIFEST_DIR must be set")
-
-    with open(
-        Path(".")
-        / "pkgs"
-        / "development"
-        / "cuda-modules"
-        / "redist-index"
-        / "data"
-        / "indices"
-        / "sha256-and-relative-path.json",
-        "w",
-        encoding="utf-8",
-    ) as file:
-        json.dump(
-            mk_index().model_dump(
-                by_alias=True,
-                exclude_none=True,
-                exclude_unset=True,
-                mode="json",
-            ),
-            file,
-            indent=2,
-            sort_keys=True,
-        )
-        file.write("\n")
-
-
-if __name__ == "__main__":
-    main()
diff --git a/pkgs/by-name/cu/cuda-redist-lib/cuda_redist_lib/extra_pydantic.py b/pkgs/by-name/cu/cuda-redist-lib/cuda_redist_lib/extra_pydantic.py
deleted file mode 100644
index 74ffb4a8d643..000000000000
--- a/pkgs/by-name/cu/cuda-redist-lib/cuda_redist_lib/extra_pydantic.py
+++ /dev/null
@@ -1,108 +0,0 @@
-# NOTE: Open bugs in Pydantic like https://github.com/pydantic/pydantic/issues/8984 prevent the full switch to the type
-# keyword introduced in Python 3.12.
-from collections.abc import ItemsView, Iterator, KeysView, Mapping, Sequence, ValuesView
-from functools import partial
-from typing import (
-    Any,
-    Final,
-    overload,
-)
-
-from pydantic import BaseModel, ConfigDict, DirectoryPath, FilePath, HttpUrl, RootModel, TypeAdapter
-from pydantic.alias_generators import to_camel
-
-ModelConfig: Final[ConfigDict] = ConfigDict(
-    alias_generator=to_camel,
-    populate_by_name=True,
-    revalidate_instances="always",
-    strict=True,
-    validate_assignment=True,
-    validate_default=True,
-)
-
-ModelConfigForbidExtra: Final[ConfigDict] = ModelConfig | ConfigDict(extra="forbid")
-
-ModelConfigAllowExtra: Final[ConfigDict] = ModelConfig | ConfigDict(extra="allow")
-
-# NOTE: pydantic.errors.PydanticUserError: Cannot use `config` when the type is a BaseModel, dataclass or TypedDict.
-# These types can have their own config and setting the config via the `config` parameter to TypeAdapter will not
-# override it, thus the `config` you passed to TypeAdapter becomes meaningless, which is probably not what you want.
-PydanticTypeAdapter: Final[partial[TypeAdapter[Any]]] = partial(TypeAdapter, config=ModelConfig)
-
-FilePathTA: Final[TypeAdapter[FilePath]] = PydanticTypeAdapter(FilePath)
-DirectoryPathTA: Final[TypeAdapter[DirectoryPath]] = PydanticTypeAdapter(DirectoryPath)
-HttpUrlTA: Final[TypeAdapter[HttpUrl]] = PydanticTypeAdapter(HttpUrl)
-
-
-class PydanticSequence[T](RootModel[Sequence[T]]):
-    """
-    Root model for a sequence.
-    """
-
-    model_config = ModelConfig
-
-    root: Sequence[T]
-
-    def __len__(self) -> int:
-        return self.root.__len__()
-
-    def __getitem__(self, index: int) -> T:
-        return self.root.__getitem__(index)
-
-    def __iter__(self) -> Iterator[T]:  # pyright: ignore[reportIncompatibleMethodOverride]
-        return self.root.__iter__()
-
-    def __contains__(self, item: T) -> bool:
-        return self.root.__contains__(item)
-
-
-class PydanticMapping[K, V](RootModel[Mapping[K, V]]):
-    """
-    Root model for a mapping.
-    """
-
-    model_config = ModelConfig
-
-    root: Mapping[K, V]
-
-    @overload
-    def get(self, __key: K) -> V | None: ...
-
-    @overload
-    def get(self, __key: K, __default: V) -> V: ...
-
-    @overload
-    def get[T](self, __key: K, __default: T) -> V | T: ...
-
-    def get[T](self, key: K, default: T = None) -> V | T:  # pyright: ignore[reportInconsistentOverload]
-        "D.get(k[,d]) -> D[k] if k in D, else d.  d defaults to None."
-        return self.root.get(key, default)
-
-    def keys(self) -> KeysView[K]:
-        "D.keys() -> a set-like object providing a view on D's keys"
-        return KeysView(self.root)
-
-    def items(self) -> ItemsView[K, V]:
-        "D.items() -> a set-like object providing a view on D's items"
-        return ItemsView(self.root)
-
-    def values(self) -> ValuesView[V]:
-        "D.values() -> an object providing a view on D's values"
-        return ValuesView(self.root)
-
-    def __len__(self) -> int:
-        return self.root.__len__()
-
-    def __contains__(self, key: K) -> bool:
-        return self.root.__contains__(key)
-
-    def __getitem__(self, key: K) -> V:
-        return self.root.__getitem__(key)
-
-
-class PydanticObject(BaseModel):
-    """
-    Base model.
-    """
-
-    model_config = ModelConfigForbidExtra
diff --git a/pkgs/by-name/cu/cuda-redist-lib/cuda_redist_lib/extra_types.py b/pkgs/by-name/cu/cuda-redist-lib/cuda_redist_lib/extra_types.py
deleted file mode 100644
index 9ff910320f35..000000000000
--- a/pkgs/by-name/cu/cuda-redist-lib/cuda_redist_lib/extra_types.py
+++ /dev/null
@@ -1,146 +0,0 @@
-# NOTE: Open bugs in Pydantic like https://github.com/pydantic/pydantic/issues/8984 prevent the full switch to the type
-# keyword introduced in Python 3.12.
-from collections.abc import Set
-from typing import (
-    Annotated,
-    Final,
-    Literal,
-    get_args,
-)
-
-from pydantic import Field, TypeAdapter
-
-from cuda_redist_lib.extra_pydantic import PydanticTypeAdapter
-
-type IgnoredRedistPlatform = Literal["windows-x86_64"]
-IgnoredRedistPlatforms: Final[Set[IgnoredRedistPlatform]] = set(get_args(IgnoredRedistPlatform.__value__))
-
-type RedistPlatform = Literal[
-    "source",  # Source-agnostic
-    "linux-aarch64",
-    "linux-ppc64le",
-    "linux-sbsa",
-    "linux-x86_64",
-]
-RedistPlatforms: Final[Set[RedistPlatform]] = set(get_args(RedistPlatform.__value__))
-
-type RedistName = Literal[
-    "cublasmp",
-    "cuda",
-    "cudnn",
-    "cudss",
-    "cuquantum",
-    "cusolvermp",
-    "cusparselt",
-    "cutensor",
-    # NOTE: Some of the earlier manifests don't follow our scheme.
-    # "nvidia-driver"
-    "nvjpeg2000",
-    "nvpl",
-    "nvtiff",
-    # TensorRT is a special case.
-    "tensorrt",
-]
-RedistNames: Final[Set[RedistName]] = set(get_args(RedistName.__value__))
-
-RedistUrlPrefix: Final[str] = "https://developer.download.nvidia.com/compute"
-
-type Md5 = Annotated[
-    str,
-    Field(
-        description="An MD5 hash.",
-        examples=["0123456789abcdef0123456789abcdef"],
-        pattern=r"[0-9a-f]{32}",
-    ),
-]
-Md5TA: Final[TypeAdapter[Md5]] = PydanticTypeAdapter(Md5)
-
-type Sha256 = Annotated[
-    str,
-    Field(
-        description="A SHA256 hash.",
-        examples=["0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef"],
-        pattern=r"[0-9a-f]{64}",
-    ),
-]
-Sha256TA: Final[TypeAdapter[Sha256]] = PydanticTypeAdapter(Sha256)
-
-type SriHash = Annotated[
-    str,
-    Field(
-        description="An SRI hash.",
-        examples=["sha256-LxcXgwe1OCRfwDsEsNLIkeNsOcx3KuF5Sj+g2dY6WD0="],
-        pattern=r"(?<algorithm>md5|sha1|sha256|sha512)-[A-Za-z0-9+/]+={0,2}",
-    ),
-]
-SriHashTA: Final[TypeAdapter[SriHash]] = PydanticTypeAdapter(SriHash)
-
-type CudaVariant = Annotated[
-    str,
-    Field(
-        description="A CUDA variant (only including major versions).",
-        examples=["cuda10", "cuda11", "cuda12"],
-        pattern=r"cuda\d+",
-    ),
-]
-CudaVariantTA: Final[TypeAdapter[CudaVariant]] = PydanticTypeAdapter(CudaVariant)
-
-type PackageName = Annotated[
-    str,
-    Field(
-        description="The name of a package.",
-        examples=["cublasmp", "cuda", "cudnn", "cudss", "cuquantum", "cusolvermp", "cusparselt", "cutensor"],
-        pattern=r"[_a-z]+",
-    ),
-]
-PackageNameTA: Final[TypeAdapter[PackageName]] = PydanticTypeAdapter(PackageName)
-
-type Date = Annotated[
-    str,
-    Field(
-        description="A date in the format YYYY-MM-DD.",
-        examples=["2022-01-01", "2022-12-31"],
-        pattern=r"\d{4}-\d{2}-\d{2}",
-    ),
-]
-DateTA: Final[TypeAdapter[Date]] = PydanticTypeAdapter(Date)
-
-type MajorVersion = Annotated[
-    str,
-    Field(
-        description="A major version number.",
-        examples=["10", "11", "12"],
-        pattern=r"\d+",
-    ),
-]
-MajorVersionTA: Final[TypeAdapter[MajorVersion]] = PydanticTypeAdapter(MajorVersion)
-
-type Version = Annotated[
-    str,
-    Field(
-        description="A version number with two-to-four components.",
-        examples=["11.0.3", "450.00.1", "22.01.03"],
-        pattern=r"\d+(?:\.\d+){1,3}",
-    ),
-]
-VersionTA: Final[TypeAdapter[Version]] = PydanticTypeAdapter(Version)
-
-type LibSoName = Annotated[
-    str,
-    Field(
-        description="The name of a shared object file.",
-        examples=["libcuda.so", "libcuda.so.1", "libcuda.so.1.2.3"],
-        pattern=r"\.so(?:\.\d+)*$",
-    ),
-]
-LibSoNameTA: TypeAdapter[LibSoName] = PydanticTypeAdapter(LibSoName)
-
-type CudaArch = Annotated[
-    str,
-    Field(
-        description="A CUDA architecture name.",
-        examples=["sm_35", "sm_50", "sm_60", "sm_70", "sm_75", "sm_80", "sm_86", "sm_90a"],
-        pattern=r"^sm_\d+[a-z]?$",
-    ),
-]
-CudaArchTA: TypeAdapter[CudaArch] = PydanticTypeAdapter(CudaArch)
diff --git a/pkgs/by-name/cu/cuda-redist-lib/cuda_redist_lib/index.py b/pkgs/by-name/cu/cuda-redist-lib/cuda_redist_lib/index.py
deleted file mode 100644
index a4ecb7662e21..000000000000
--- a/pkgs/by-name/cu/cuda-redist-lib/cuda_redist_lib/index.py
+++ /dev/null
@@ -1,166 +0,0 @@
-# NOTE: Open bugs in Pydantic like https://github.com/pydantic/pydantic/issues/8984 prevent the full switch to the type
-# keyword introduced in Python 3.12.
-from collections.abc import Mapping
-from logging import Logger
-from pathlib import Path
-from typing import (
-    Final,
-    Self,
-    TypeAlias,
-)
-
-from cuda_redist_lib.extra_pydantic import PydanticMapping, PydanticObject
-from cuda_redist_lib.extra_types import (
-    CudaVariant,
-    PackageName,
-    RedistName,
-    RedistNames,
-    RedistPlatform,
-    Sha256,
-    Version,
-)
-from cuda_redist_lib.logger import get_logger
-from cuda_redist_lib.manifest import (
-    NvidiaManifest,
-    NvidiaPackage,
-    NvidiaReleaseV2,
-    NvidiaReleaseV3,
-    get_nvidia_manifest,
-    get_nvidia_manifest_versions,
-)
-from cuda_redist_lib.utilities import mk_relative_path
-
-logger: Final[Logger] = get_logger(__name__)
-
-
-class PackageInfo(PydanticObject):
-    """
-    A package in the manifest, with a hash and a relative path.
-
-    The relative path is None when it can be reconstructed from information in the index.
-
-    A case where the relative path is non-None: TensorRT, which does not follow the usual naming convention.
-    """
-
-    sha256: Sha256
-    relative_path: None | Path = None
-
-
-PackageVariants: TypeAlias = PydanticMapping[None | CudaVariant, PackageInfo]
-
-Packages: TypeAlias = PydanticMapping[RedistPlatform, PackageVariants]
-
-
-class ReleaseInfo(PydanticObject):
-    """
-    Top-level values in the manifest from keys not prefixed with release_, augmented with the package_name.
-    """
-
-    license_path: None | Path = None
-    license: None | str = None
-    name: None | str = None
-    version: Version
-
-    @classmethod
-    def mk(cls: type[Self], nvidia_release: NvidiaReleaseV2 | NvidiaReleaseV3) -> Self:
-        """
-        Creates an instance of ReleaseInfo from the provided manifest dictionary, removing the fields
-        used to create the instance from the dictionary.
-        """
-        return cls.model_validate({
-            "license_path": nvidia_release.license_path,
-            "license": nvidia_release.license,
-            "name": nvidia_release.name,
-            "version": nvidia_release.version,
-        })
-
-
-class Release(PydanticObject):
-    release_info: ReleaseInfo
-    packages: Packages
-
-    @classmethod
-    def mk(
-        cls: type[Self],
-        package_name: PackageName,
-        nvidia_release: NvidiaReleaseV2 | NvidiaReleaseV3,
-    ) -> Self:
-        release_info = ReleaseInfo.mk(nvidia_release)
-
-        packages: dict[RedistPlatform, PackageVariants] = {
-            platform: mk_package_hashes(
-                package_name,
-                release_info,
-                platform,
-                package_or_cuda_variants_to_packages,
-            )
-            for platform, package_or_cuda_variants_to_packages in nvidia_release.packages().items()
-        }
-
-        return cls.model_validate({"release_info": release_info, "packages": packages})
-
-
-Manifest: TypeAlias = PydanticMapping[PackageName, Release]
-
-VersionedManifests: TypeAlias = PydanticMapping[Version, Manifest]
-
-Index: TypeAlias = PydanticMapping[RedistName, VersionedManifests]
-
-
-def mk_package_hashes(
-    package_name: PackageName,
-    release_info: ReleaseInfo,
-    platform: RedistPlatform,
-    package_or_cuda_variants_to_packages: NvidiaPackage | Mapping[CudaVariant, NvidiaPackage],
-) -> PackageVariants:
-    """
-    Creates an instance of PackageInfo from the provided manifest dictionary, removing the fields
-    used to create the instance from the dictionary.
-    NOTE: Because the keys may be prefixed with "cuda", indicating multiple packages, we return a sequence of
-    PackageInfo instances.
-    """
-    infos: dict[None | CudaVariant, PackageInfo] = {}
-    for cuda_variant_name, nvidia_package in (
-        {None: package_or_cuda_variants_to_packages}
-        if isinstance(package_or_cuda_variants_to_packages, NvidiaPackage)
-        else package_or_cuda_variants_to_packages
-    ).items():
-        sha256 = nvidia_package.sha256
-
-        # Verify that we can compute the correct relative path before throwing it away.
-        actual_relative_path = nvidia_package.relative_path
-        expected_relative_path = mk_relative_path(package_name, platform, release_info.version, cuda_variant_name)
-        package_info: PackageInfo
-        if actual_relative_path != expected_relative_path:
-            # TensorRT will fail this check because it doesn't follow the usual naming convention.
-            if release_info.name != "NVIDIA TensorRT":
-                logger.info("Expected relative path to be %s, got %s", expected_relative_path, actual_relative_path)
-            package_info = PackageInfo.model_validate({"sha256": sha256, "relative_path": actual_relative_path})
-        else:
-            package_info = PackageInfo.model_validate({"sha256": sha256, "relative_path": None})
-
-        infos[cuda_variant_name] = package_info
-    return PackageVariants.model_validate(infos)
-
-
-def mk_manifest(redist_name: RedistName, version: Version, nvidia_manifest: None | NvidiaManifest = None) -> Manifest:
-    if nvidia_manifest is None:
-        nvidia_manifest = get_nvidia_manifest(redist_name, version)
-
-    releases: dict[str, Release] = {
-        package_name: release
-        for package_name, nvidia_release in nvidia_manifest.releases().items()
-        # Don't include releases for packages that have no packages for the platforms we care about.
-        if len((release := Release.mk(package_name, nvidia_release)).packages) != 0
-    }
-
-    return Manifest.model_validate(releases)
-
-
-def mk_index() -> Index:
-    return Index.model_validate({
-        redist_name: {
-            version: mk_manifest(redist_name, version) for version in get_nvidia_manifest_versions(redist_name)
-        }
-        for redist_name in RedistNames
-    })
diff --git a/pkgs/by-name/cu/cuda-redist-lib/cuda_redist_lib/logger.py b/pkgs/by-name/cu/cuda-redist-lib/cuda_redist_lib/logger.py
deleted file mode 100644
index 28c70ad6124d..000000000000
--- a/pkgs/by-name/cu/cuda-redist-lib/cuda_redist_lib/logger.py
+++ /dev/null
@@ -1,26 +0,0 @@
-import logging
-
-import rich.logging
-
-LOGGING_LEVEL = logging.INFO
-
-
-def get_logger(name: str) -> logging.Logger:
-    logger = logging.getLogger(name)
-    logger.setLevel(LOGGING_LEVEL)
-
-    handler = rich.logging.RichHandler(
-        console=rich.console.Console(
-            color_system=None,
-            emoji=False,
-            highlight=False,
-            markup=False,
-            stderr=True,
-        ),
-        rich_tracebacks=True,
-        show_time=False,
-    )
-    handler.setFormatter(logging.Formatter("%(message)s"))
-    logger.addHandler(handler)
-
-    return logger
diff --git a/pkgs/by-name/cu/cuda-redist-lib/cuda_redist_lib/manifest.py b/pkgs/by-name/cu/cuda-redist-lib/cuda_redist_lib/manifest.py
deleted file mode 100644
index cc919f33605b..000000000000
--- a/pkgs/by-name/cu/cuda-redist-lib/cuda_redist_lib/manifest.py
+++ /dev/null
@@ -1,278 +0,0 @@
-# NOTE: Open bugs in Pydantic like https://github.com/pydantic/pydantic/issues/8984 prevent the full switch to the type
-# keyword introduced in Python 3.12.
-import os
-import re
-from collections.abc import Mapping, Sequence
-from io import TextIOWrapper
-from logging import Logger
-from pathlib import Path
-from typing import Annotated, Final, Self, override
-from urllib import request
-
-from pydantic import Field, field_validator, model_validator
-
-from cuda_redist_lib.extra_pydantic import ModelConfigAllowExtra, PydanticObject
-from cuda_redist_lib.extra_types import (
-    CudaVariant,
-    Date,
-    IgnoredRedistPlatforms,
-    MajorVersion,
-    Md5,
-    PackageName,
-    PackageNameTA,
-    RedistName,
-    RedistPlatform,
-    RedistPlatforms,
-    RedistUrlPrefix,
-    Sha256,
-    Version,
-    VersionTA,
-)
-from cuda_redist_lib.logger import get_logger
-
-logger: Final[Logger] = get_logger(__name__)
-
-
-class NvidiaPackage(PydanticObject):
-    relative_path: Annotated[Path, Field(description="Relative path to the package from the index URL.")]
-    sha256: Annotated[Sha256, Field(description="SHA256 hash of the package.")]
-    md5: Annotated[Md5, Field(description="MD5 hash of the package.")]
-    size: Annotated[str, Field(description="Size of the package in bytes, as a string.", pattern=r"\d+")]
-
-
-class NvidiaReleaseCommon(PydanticObject):
-    name: Annotated[str, Field(description="Full name and description of the release.")]
-    license: Annotated[str, Field(description="License under which the release is distributed.")]
-    license_path: Annotated[None | Path, Field(description="Relative path to the license file.", default=None)]
-    version: Annotated[Version, Field(description="Version of the release.")]
-
-    def packages(self) -> Mapping[RedistPlatform, NvidiaPackage | Mapping[CudaVariant, NvidiaPackage]]:
-        raise NotImplementedError()
-
-
-def check_extra_keys_are_platforms[T: NvidiaReleaseCommon](self: T) -> T:
-    """
-    Ensure that all redistributable platforms are present as keys. Additionally removes ignored platforms from the
-    extra fields.
-
-    This is to avoid the scenario wherein the platforms are updated but this class is not.
-    """
-    if not self.__pydantic_extra__:
-        raise ValueError("No redistributable platforms found.")
-
-    # Remove ignored platforms
-    for platform in IgnoredRedistPlatforms & self.__pydantic_extra__.keys():
-        del self.__pydantic_extra__[platform]  # pyright: ignore[reportArgumentType]
-
-    # Check for keys which are not platforms
-    if unexpected_keys := self.__pydantic_extra__.keys() - RedistPlatforms:
-        unexpected_keys_str = ", ".join(sorted(unexpected_keys))
-        raise ValueError(f"Unexpected platform key(s) encountered: {unexpected_keys_str}")
-
-    return self
-
-
-# Does not have or use `cuda_variant` field
-# Does not have a `source` platform
-class NvidiaReleaseV2(NvidiaReleaseCommon):
-    model_config = ModelConfigAllowExtra
-    __pydantic_extra__: dict[  # pyright: ignore[reportIncompatibleVariableOverride]
-        RedistPlatform,  # NOTE: This is an invariant we must maintain
-        NvidiaPackage,
-    ]
-
-    @model_validator(mode="after")
-    def check_extra_keys_are_platforms(self) -> Self:
-        return check_extra_keys_are_platforms(self)
-
-    @override
-    def packages(self) -> Mapping[RedistPlatform, NvidiaPackage]:
-        return self.__pydantic_extra__
-
-
-# Has `cuda_variant` field
-class NvidiaReleaseV3(NvidiaReleaseCommon):
-    model_config = ModelConfigAllowExtra
-    __pydantic_extra__: dict[  # pyright: ignore[reportIncompatibleVariableOverride]
-        RedistPlatform,  # NOTE: This is an invariant we must maintain
-        NvidiaPackage | Mapping[CudaVariant, NvidiaPackage],  # NOTE: `source` does not use cuda variants
-    ]
-
-    cuda_variant: Annotated[Sequence[MajorVersion], Field(description="CUDA variants supported by the release.")]
-
-    @field_validator("cuda_variant", mode="after")
-    @classmethod
-    def validate_cuda_variant(cls, value: Sequence[MajorVersion]) -> Sequence[MajorVersion]:
-        if value == []:
-            raise ValueError("`cuda_variant` cannot be an empty list.")
-        return value
-
-    @model_validator(mode="after")
-    def check_extra_keys_are_platforms(self) -> Self:
-        return check_extra_keys_are_platforms(self)
-
-    @model_validator(mode="after")
-    def check_source_is_present(self) -> Self:
-        """
-        Ensure that the `source` platform is exclusive with all the others.
-        """
-        if "source" in self.__pydantic_extra__:
-            if len(self.__pydantic_extra__) > 1:
-                raise ValueError("The `source` platform is exclusive with all the others.")
-
-            if self.cuda_variant != []:
-                raise ValueError("The `source` platform requires `cuda_variant` be empty.")
-
-        return self
-
-    @model_validator(mode="after")
-    def check_extra_have_cuda_variant_keys(self) -> Self:
-        """
-        Ensure the values of the extra fields are objects keyed by CUDA variant.
-        """
-        allowed_cuda_variants = {f"cuda{major_version}" for major_version in self.cuda_variant}
-        for platform, variants in self.__pydantic_extra__.items():
-            if platform == "source" and not isinstance(variants, NvidiaPackage):
-                raise ValueError("The `source` platform must have a single package.")
-            elif not isinstance(variants, Mapping):
-                raise ValueError(f"Platform {platform} does not have a mapping of CUDA variants.")
-
-            # Check for keys which are not CUDA variants
-            if unexpected_keys := variants.keys() - allowed_cuda_variants:
-                unexpected_keys_str = ", ".join(sorted(unexpected_keys))
-                raise ValueError(
-                    f"Unexpected CUDA variant(s) encountered for platform {platform}: {unexpected_keys_str}"
-                )
-
-        return self
-
-    @override
-    def packages(self) -> Mapping[RedistPlatform, NvidiaPackage | Mapping[CudaVariant, NvidiaPackage]]:
-        return self.__pydantic_extra__
-
-
-# A manifest contains many release objects.
-class NvidiaManifest(PydanticObject):
-    model_config = ModelConfigAllowExtra
-    __pydantic_extra__: dict[  # pyright: ignore[reportIncompatibleVariableOverride]
-        PackageName,  # NOTE: This is an invariant we must maintain
-        NvidiaReleaseV3 | NvidiaReleaseV2,
-    ]
-
-    release_date: Annotated[Date, Field(description="Date of the manifest.")]
-    release_label: Annotated[None | Version, Field(description="Label of the manifest.", default=None)]
-    release_product: Annotated[
-        None | RedistName | str,  # NOTE: This should be RedistName, but cublasmp 0.1.0 release does not conform
-        Field(
-            description="Product name of the manifest.",
-            default=None,
-        ),
-    ]
-
-    @model_validator(mode="after")
-    def check_extra_keys_are_package_names(self) -> Self:
-        """
-        Ensure that all keys in `__pydantic_extra__` are package names.
-        """
-        if not self.__pydantic_extra__:
-            raise ValueError("No redistributable packages found.")
-
-        # Check for keys which are not package names
-        for potential_package_name in self.__pydantic_extra__.keys():
-            _ = PackageNameTA.validate_strings(potential_package_name)
-
-        return self
-
-    def releases(self) -> Mapping[PackageName, NvidiaReleaseV2 | NvidiaReleaseV3]:
-        return self.__pydantic_extra__
-
-
-# Returns true if the version should be ignored.
-def is_ignored_nvidia_manifest(redist_name: RedistName, version: Version) -> None | str:
-    match redist_name:
-        # These CUDA manifests are old enough that they don't conform to the same structure as the newer ones.
-        case "cuda" if version in {
-            "11.0.3",
-            "11.1.1",
-            "11.2.0",
-            "11.2.1",
-            "11.2.2",
-            "11.3.0",
-            "11.3.1",
-            "11.4.0",
-            "11.4.1",
-        }:
-            return "does not conform to the expected structure"
-        # The cuDNN manifests with four-component versions don't have a cuda_variant field.
-        # The three-component versions are fine.
-        case "cudnn" if len(version.split(".")) == 4:  # noqa: PLR2004
-            return "uses lib directory structure instead of cuda variant"
-        case _:
-            return None
-
-
-def get_nvidia_manifest_versions(redist_name: RedistName) -> Sequence[Version]:
-    logger.info("Getting versions for %s", redist_name)
-    regex_pattern = re.compile(
-        r"""
-        redistrib_           # Match 'redistrib_'
-        (\d+(?:\.\d+){1,3})  # Capture a version number with 2-4 components
-        \.json               # Match '.json'
-        """,
-        flags=re.VERBOSE,
-    )
-
-    # Map major and minor component to the tuple of all components and the version string.
-    version_dict: dict[tuple[int, ...], tuple[tuple[int, ...], Version]] = {}
-
-    # For CUDA, and CUDA only, we take only the latest minor version for each major version.
-    # For other packages, like cuDNN, we take the latest patch version for each minor version.
-    # An example of why we do this: between patch releases of cuDNN, NVIDIA may not offer support for all
-    # architecutres! For instance, cuDNN 8.9.5 supports Jetson, but cuDNN 8.9.6 does not.
-    num_components: int
-    match redist_name:
-        case "cuda":
-            num_components = 2
-        case _:
-            num_components = 3
-
-    listing: str
-    match redist_name:
-        case "tensorrt":
-            listing = "\n".join(
-                redistrib_path.name
-                for redistrib_path in Path(os.environ["TENSORRT_MANIFEST_DIR"]).iterdir()
-                if redistrib_path.is_file()
-            )
-        case _:
-            with request.urlopen(f"{RedistUrlPrefix}/{redist_name}/redist/index.html") as response:
-                listing = response.read().decode("utf-8")
-
-    for raw_version_match in regex_pattern.finditer(listing):
-        raw_version: str = raw_version_match.group(1)
-        version = VersionTA.validate_strings(raw_version)
-
-        reason = is_ignored_nvidia_manifest(redist_name, version)
-        if reason:
-            logger.info("Ignoring manifest %s version %s: %s", redist_name, version, reason)
-            continue
-
-        # Take only the latest minor version for each major version.
-        components = tuple(map(int, version.split(".")))
-        existing_components, _ = version_dict.get(components[:num_components], (None, None))
-        if existing_components is None or components > existing_components:
-            version_dict[components[:num_components]] = (components, version)
-
-    return [version for _, version in version_dict.values()]
-
-
-def get_nvidia_manifest(redist_name: RedistName, version: Version) -> NvidiaManifest:
-    logger.info("Getting manifest for %s %s", redist_name, version)
-    context: TextIOWrapper
-    match redist_name:
-        case "tensorrt":
-            context = (Path(os.environ["TENSORRT_MANIFEST_DIR"]) / f"redistrib_{version}.json").open(encoding="utf-8")
-        case _:
-            context = request.urlopen(f"{RedistUrlPrefix}/{redist_name}/redist/redistrib_{version}.json")
-
-    return NvidiaManifest.model_validate_json(context.read())
diff --git a/pkgs/by-name/cu/cuda-redist-lib/cuda_redist_lib/py.typed b/pkgs/by-name/cu/cuda-redist-lib/cuda_redist_lib/py.typed
deleted file mode 100644
index e69de29bb2d1..000000000000
diff --git a/pkgs/by-name/cu/cuda-redist-lib/cuda_redist_lib/utilities.py b/pkgs/by-name/cu/cuda-redist-lib/cuda_redist_lib/utilities.py
deleted file mode 100644
index 5197e2f5d0cf..000000000000
--- a/pkgs/by-name/cu/cuda-redist-lib/cuda_redist_lib/utilities.py
+++ /dev/null
@@ -1,34 +0,0 @@
-# NOTE: Open bugs in Pydantic like https://github.com/pydantic/pydantic/issues/8984 prevent the full switch to the type
-# keyword introduced in Python 3.12.
-import base64
-from pathlib import Path
-
-from cuda_redist_lib.extra_types import CudaVariant, PackageName, RedistPlatform, Sha256, SriHash, SriHashTA, Version
-
-
-def sha256_to_sri_hash(sha256: Sha256) -> SriHash:
-    """
-    Convert a Base16 SHA-256 hash to a Subresource Integrity (SRI) hash.
-    """
-    sha256_bytes = bytes.fromhex(sha256)
-    base64_hash = base64.b64encode(sha256_bytes).decode("utf-8")
-    sri_hash = f"sha256-{base64_hash}"
-    return SriHashTA.validate_strings(sri_hash)
-
-
-def mk_relative_path(
-    package_name: PackageName,
-    platform: RedistPlatform,
-    version: Version,
-    cuda_variant: None | CudaVariant,
-) -> Path:
-    return (
-        Path(package_name)
-        / platform
-        / "-".join([
-            package_name,
-            platform,
-            (version + (f"_{cuda_variant}" if cuda_variant is not None else "")),
-            "archive.tar.xz",
-        ])
-    )
diff --git a/pkgs/by-name/cu/cuda-redist-lib/package.nix b/pkgs/by-name/cu/cuda-redist-lib/package.nix
deleted file mode 100644
index 3049ce4f6c58..000000000000
--- a/pkgs/by-name/cu/cuda-redist-lib/package.nix
+++ /dev/null
@@ -1,88 +0,0 @@
-{ lib, python312Packages }:
-let
-  inherit (lib.fileset) toSource unions;
-  inherit (lib.trivial) flip importTOML;
-  callPackage = flip python312Packages.callPackage { };
-  pyprojectAttrs = importTOML ./pyproject.toml;
-in
-callPackage (
-  {
-    annotated-types,
-    buildPythonPackage,
-    flit-core,
-    lib,
-    makeWrapper,
-    pydantic,
-    pyright,
-    rich,
-    ruff,
-  }:
-  let
-    finalAttrs = {
-      pname = pyprojectAttrs.project.name;
-      inherit (pyprojectAttrs.project) version;
-      pyproject = true;
-      src = toSource {
-        root = ./.;
-        fileset = unions [
-          ./pyproject.toml
-          ./cuda_redist_lib
-          ./tensorrt
-        ];
-      };
-      nativeBuildInputs = [ makeWrapper ];
-      build-system = [ flit-core ];
-      dependencies = [
-        annotated-types
-        pydantic
-        rich
-      ];
-      pythonImportsCheck = [ finalAttrs.pname ];
-      nativeCheckInputs = [
-        pyright
-        ruff
-      ];
-      passthru.optional-dependencies.dev = [
-        pyright
-        ruff
-      ];
-      doCheck = true;
-      checkPhase =
-        # preCheck
-        ''
-          runHook preCheck
-        ''
-        # Check with ruff
-        + ''
-          echo "Linting with ruff"
-          ruff check
-          echo "Checking format with ruff"
-          ruff format --diff
-        ''
-        # Check with pyright
-        + ''
-          echo "Typechecking with pyright"
-          pyright --warnings
-          echo "Verifying type completeness with pyright"
-          pyright --verifytypes ${finalAttrs.pname} --ignoreexternal
-        ''
-        # postCheck
-        + ''
-          runHook postCheck
-        '';
-      postInstall = ''
-        mkdir -p "$out/share"
-        cp -r "$src/tensorrt" "$out/share"
-        wrapProgram "$out/bin/mk-index-of-sha256-and-relative-path" \
-          --set TENSORRT_MANIFEST_DIR "$out/share/tensorrt"
-      '';
-      meta = with lib; {
-        description = pyprojectAttrs.project.description;
-        homepage = pyprojectAttrs.project.urls.Homepage;
-        maintainers = with maintainers; [ connorbaker ];
-        mainProgram = "mk-index-of-sha256-and-relative-path";
-      };
-    };
-  in
-  buildPythonPackage finalAttrs
-)
diff --git a/pkgs/by-name/cu/cuda-redist-lib/pyproject.toml b/pkgs/by-name/cu/cuda-redist-lib/pyproject.toml
deleted file mode 100644
index f502ed191305..000000000000
--- a/pkgs/by-name/cu/cuda-redist-lib/pyproject.toml
+++ /dev/null
@@ -1,41 +0,0 @@
-[build-system]
-requires = ["flit_core >=3.2,<4"]
-build-backend = "flit_core.buildapi"
-
-[project]
-name = "cuda_redist_lib"
-version = "0.1.0"
-authors = [{ name = "Connor Baker", email = "connorbaker@tweag.io" }]
-requires-python = ">=3.12"
-license = { text = "BSD-3-Clause" }
-description = "Library of functions for NVIDIA's redistributable manifests"
-dependencies = ["annotated-types", "pydantic", "rich"]
-
-[project.optional-dependencies]
-dev = ["ruff"]
-
-[project.scripts]
-mk-index-of-sha256-and-relative-path = "cuda_redist_lib:__main__.main"
-
-[project.urls]
-Homepage = "https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name/cu/cuda-redist-lib"
-
-[tool.ruff]
-line-length = 120
-
-[tool.ruff.format]
-preview = true
-
-[tool.ruff.lint]
-preview = true
-select = ["F", "E", "W", "I", "PL", "FURB", "LOG", "RUF", "G", "TID"]
-ignore = [
-  # Ignore functions with many arguments (I like currying)
-  "PLR0913",
-]
-
-[tool.pyright]
-include = ["./cuda_redist_lib"]
-pythonVersion = "3.12"
-pythonPlatform = "Linux"
-typeCheckingMode = "strict"
diff --git a/pkgs/by-name/cu/cuda-redist-lib/tensorrt/README.md b/pkgs/by-name/cu/cuda-redist-lib/tensorrt/README.md
deleted file mode 100644
index 5f282ec2c211..000000000000
--- a/pkgs/by-name/cu/cuda-redist-lib/tensorrt/README.md
+++ /dev/null
@@ -1,28 +0,0 @@
-# tensorrt
-
-These redistributable manifests are made by hand to allow TensorRT to be packaged with the same functionality the other NVIDIA redistributable libraries are packaged with.
-
-Only available from 10.0.0 and onwards, which is when NVIDIA stopped putting them behind a login wall.
-
-You can find them at: <https://github.com/NVIDIA/TensorRT?tab=readme-ov-file#optional---if-not-using-tensorrt-container-specify-the-tensorrt-ga-release-build-path>.
-
-Construct entries using the provider `helper.sh` script.
-
-As an example:
-
-```console
-$ ./tensorrt/helper.sh 12.5 10.2.0.19 windows-x86_64
-main: storePath: /nix/store/l2hq83ihj3bcm4z836cz2dw3ilkhwrpy-TensorRT-10.2.0.19.Windows.win10.cuda-12.5.zip
-{
-  "windows-x86_64": {
-    "cuda12": {
-      "md5": "70282ec501c9e395a3ffdd0d2baf9d95",
-      "relative_path": "tensorrt/10.2.0/zip/TensorRT-10.2.0.19.Windows.win10.cuda-12.5.zip",
-      "sha256": "4a9c6e279fd36559551a6d88e37d835db5ebdc950246160257b0b538960e57fa",
-      "size": "1281366141"
-    }
-  }
-}
-```
-
-The `storePath` is useful for determining the date of the release.
diff --git a/pkgs/by-name/cu/cuda-redist-lib/tensorrt/helper.sh b/pkgs/by-name/cu/cuda-redist-lib/tensorrt/helper.sh
deleted file mode 100755
index 67acea1bf3a4..000000000000
--- a/pkgs/by-name/cu/cuda-redist-lib/tensorrt/helper.sh
+++ /dev/null
@@ -1,127 +0,0 @@
-#!/usr/bin/env bash
-
-# Requires nix and jq
-
-set -euo pipefail
-
-mkRelativePath() {
-  local -r cudaMajorMinorVersion=${1:?}
-  local -r tensorrtMajorMinorPatchBuildVersion=${2:?}
-  local -r redistArch=${3:?}
-
-  local -r tensorrtMajorMinorPatchVersion="$(echo "$tensorrtMajorMinorPatchBuildVersion" | cut -d. -f1-3)"
-  local -r tensorrtMinorVersion="$(echo "$tensorrtMajorMinorPatchVersion" | cut -d. -f2)"
-
-  local archiveDir=""
-  local archiveExtension=""
-  local osName=""
-  local platformName=""
-  case "$redistArch" in
-  linux-aarch64) archiveDir="tars" && archiveExtension="tar.gz" && osName="l4t" && platformName="aarch64-gnu" ;;
-  linux-sbsa)
-    archiveDir="tars" && archiveExtension="tar.gz" && platformName="aarch64-gnu"
-    # 10.0-10.3 use Ubuntu 22.40, 10.4+ use Ubuntu 24.04
-    case "$tensorrtMinorVersion" in
-    0|1|2|3) osName="Ubuntu-22.04" ;;
-    *) osName="Ubuntu-24.04" ;;
-    esac
-    ;;
-  linux-x86_64) archiveDir="tars" && archiveExtension="tar.gz" && osName="Linux" && platformName="x86_64-gnu" ;;
-  windows-x86_64)
-    archiveExtension="zip" && platformName="win10" 
-    # Windows info is different for 10.0.*
-    case "$tensorrtMinorVersion" in
-    0) archiveDir="zips" && osName="Windows10" ;;
-    *) archiveDir="zip" && osName="Windows" ;;
-    esac
-    ;;
-  *)
-    echo "mkRelativePath: Unsupported redistArch: $redistArch" >&2
-    exit 1
-    ;;
-  esac
-
-  local -r relativePath="tensorrt/$tensorrtMajorMinorPatchVersion/$archiveDir/TensorRT-${tensorrtMajorMinorPatchBuildVersion}.${osName}.${platformName}.cuda-${cudaMajorMinorVersion}.${archiveExtension}"
-  echo "$relativePath"
-}
-
-getNixStorePath() {
-  local -r relativePath=${1:?}
-  local -r jsonBlob="$(nix store prefetch-file --json "https://developer.nvidia.com/downloads/compute/machine-learning/$relativePath")"
-  if [[ -z $jsonBlob ]]; then
-    echo "getNixStorePath: Failed to fetch jsonBlob for relativePath: $relativePath" >&2
-    exit 1
-  fi
-  local -r storePath="$(echo "$jsonBlob" | jq -cr '.storePath')"
-  echo "$storePath"
-}
-
-printOutput() {
-  local -r cudaMajorMinorVersion=${1:?}
-  local -r redistArch=${2:?}
-  local -r md5Hash=${3:?}
-  local -r relativePath=${4:?}
-  local -r sha256Hash=${5:?}
-  local -r size=${6:?}
-
-  local -r cudaVariant="cuda$(echo "$cudaMajorMinorVersion" | cut -d. -f1)"
-
-  # Echo everything to stdout using JQ to format the output as JSON
-  jq \
-    --raw-output \
-    --sort-keys \
-    --null-input \
-    --arg redistArch "$redistArch" \
-    --arg cudaVariant "$cudaVariant" \
-    --arg md5Hash "$md5Hash" \
-    --arg relativePath "$relativePath" \
-    --arg sha256Hash "$sha256Hash" \
-    --arg size "$size" \
-    '{
-      $redistArch: {
-        $cudaVariant: {
-          md5: $md5Hash,
-          relative_path: $relativePath,
-          sha256: $sha256Hash,
-          size: $size
-        }
-      }
-    }'
-}
-
-main() {
-  local -r cudaMajorMinorVersion=${1:?}
-  if [[ ! $cudaMajorMinorVersion =~ ^[0-9]+\.[0-9]+$ ]]; then
-    echo "main: Invalid cudaMajorMinorVersion: $cudaMajorMinorVersion" >&2
-    exit 1
-  fi
-
-  local -r tensorrtMajorMinorPatchBuildVersion=${2:?}
-  if [[ ! $tensorrtMajorMinorPatchBuildVersion =~ ^[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
-    echo "main: Invalid tensorrtMajorMinorPatchBuildVersion: $tensorrtMajorMinorPatchBuildVersion" >&2
-    exit 1
-  fi
-
-  local -r redistArch=${3:?}
-  case "$redistArch" in
-  linux-aarch64) ;;
-  linux-sbsa) ;;
-  linux-x86_64) ;;
-  windows-x86_64) ;;
-  *)
-    echo "main: Unsupported redistArch: $redistArch" >&2
-    exit 1
-    ;;
-  esac
-
-  local -r relativePath="$(mkRelativePath "$cudaMajorMinorVersion" "$tensorrtMajorMinorPatchBuildVersion" "$redistArch")"
-  local -r storePath="$(getNixStorePath "$relativePath")"
-  echo "main: storePath: $storePath" >&2
-  local -r md5Hash="$(nix hash file --type md5 --base16 "$storePath")"
-  local -r sha256Hash="$(nix hash file --type sha256 --base16 "$storePath")"
-  local -r size="$(du -b "$storePath" | cut -f1)"
-
-  printOutput "$cudaMajorMinorVersion" "$redistArch" "$md5Hash" "$relativePath" "$sha256Hash" "$size"
-}
-
-main "$@"
diff --git a/pkgs/by-name/cu/cuda-redist-lib/tensorrt/redistrib_10.0.1.json b/pkgs/by-name/cu/cuda-redist-lib/tensorrt/redistrib_10.0.1.json
deleted file mode 100644
index 20a111787ad5..000000000000
--- a/pkgs/by-name/cu/cuda-redist-lib/tensorrt/redistrib_10.0.1.json
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  "release_date": "2024-04-15",
-  "release_label": "10.0.1",
-  "release_product": "tensorrt",
-  "tensorrt": {
-    "name": "NVIDIA TensorRT",
-    "license": "TensorRT",
-    "version": "10.0.1.6",
-    "cuda_variant": ["11", "12"],
-    "linux-aarch64": {
-      "cuda12": {
-        "md5": "34a63595d03ef613a8c5e152f32cb3a7",
-        "relative_path": "tensorrt/10.0.1/tars/TensorRT-10.0.1.6.l4t.aarch64-gnu.cuda-12.4.tar.gz",
-        "sha256": "27f0163f03e43ef4841143c6ed4e4c53381f111a62fd3d7f0bab5f9d92145e8b",
-        "size": "666711593"
-      }
-    },
-    "linux-sbsa": {
-      "cuda12": {
-        "md5": "17e6efd8e73c5aa519186afd17971cf4",
-        "relative_path": "tensorrt/10.0.1/tars/TensorRT-10.0.1.6.Ubuntu-22.04.aarch64-gnu.cuda-12.4.tar.gz",
-        "sha256": "9415d499f75aceed0057cf2b85cf6f92cfc9a3ebde89bf70309e31e2f95b9468",
-        "size": "2339317496"
-      }
-    },
-    "linux-x86_64": {
-      "cuda11": {
-        "md5": "8a8044a8b33911380fd27d06d16197e4",
-        "relative_path": "tensorrt/10.0.1/tars/TensorRT-10.0.1.6.Linux.x86_64-gnu.cuda-11.8.tar.gz",
-        "sha256": "5a42364ee9ac80a76f540da8b22358ab28ff456c60bd0428f9020fe0dc0f7e32",
-        "size": "2344859851"
-      },
-      "cuda12": {
-        "md5": "b19adfb78e3c1d630f2ae67967de9399",
-        "relative_path": "tensorrt/10.0.1/tars/TensorRT-10.0.1.6.Linux.x86_64-gnu.cuda-12.4.tar.gz",
-        "sha256": "a5cd2863793d69187ce4c73b2fffc1f470ff28cfd91e3640017e53b8916453d5",
-        "size": "2349001911"
-      }
-    },
-    "windows-x86_64": {
-      "cuda11": {
-        "md5": "9c5fc49bbc32ccafb3f2e8baf284668f",
-        "relative_path": "tensorrt/10.0.1/zips/TensorRT-10.0.1.6.Windows10.win10.cuda-11.8.zip",
-        "sha256": "1f6ab09315017d5d8aeb21c8dc33391c175d70b106262c456807f114bb40ef5b",
-        "size": "1243178280"
-      },
-      "cuda12": {
-        "md5": "997f478bcc86d42b82b4ea71ff1e26f4",
-        "relative_path": "tensorrt/10.0.1/zips/TensorRT-10.0.1.6.Windows10.win10.cuda-12.4.zip",
-        "sha256": "d667bd10b178e239b621a8929008ef3e27967d181bf07a39845a0f99edeec47a",
-        "size": "1256712427"
-      }
-    }
-  }
-}
diff --git a/pkgs/by-name/cu/cuda-redist-lib/tensorrt/redistrib_10.1.0.json b/pkgs/by-name/cu/cuda-redist-lib/tensorrt/redistrib_10.1.0.json
deleted file mode 100644
index 60733fbd0ed9..000000000000
--- a/pkgs/by-name/cu/cuda-redist-lib/tensorrt/redistrib_10.1.0.json
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  "release_date": "2024-05-29",
-  "release_label": "10.1.0",
-  "release_product": "tensorrt",
-  "tensorrt": {
-    "name": "NVIDIA TensorRT",
-    "license": "TensorRT",
-    "version": "10.1.0.27",
-    "cuda_variant": ["11", "12"],
-    "linux-aarch64": {
-      "cuda12": {
-        "md5": "1408cef1b8cc3b84dd1e9d70c3b84243",
-        "relative_path": "tensorrt/10.1.0/tars/TensorRT-10.1.0.27.l4t.aarch64-gnu.cuda-12.4.tar.gz",
-        "sha256": "508048d1ebf01f56265f0a15236c9570701ad5a59199a736ab43336a62be1be7",
-        "size": "665980780"
-      }
-    },
-    "linux-sbsa": {
-      "cuda12": {
-        "md5": "4bb9d517f83a5423c1baa619bcfd0e58",
-        "relative_path": "tensorrt/10.1.0/tars/TensorRT-10.1.0.27.Ubuntu-22.04.aarch64-gnu.cuda-12.4.tar.gz",
-        "sha256": "6c37f3852ac278401b873a3e5df7afea51c43c4c5616aa2415b008d6cd69ddb3",
-        "size": "2398575314"
-      }
-    },
-    "linux-x86_64": {
-      "cuda11": {
-        "md5": "449d5d601a898f23e94cc15a8b91d8ac",
-        "relative_path": "tensorrt/10.1.0/tars/TensorRT-10.1.0.27.Linux.x86_64-gnu.cuda-11.8.tar.gz",
-        "sha256": "b82256748ee82b1c11f392492c5a21bbb43c33d631daf0ead6580809861c3566",
-        "size": "2416878753"
-      },
-      "cuda12": {
-        "md5": "a9edcabc460f3a1411985668a21a5fa5",
-        "relative_path": "tensorrt/10.1.0/tars/TensorRT-10.1.0.27.Linux.x86_64-gnu.cuda-12.4.tar.gz",
-        "sha256": "606436ed219c72d1a25a889b2b0ae5cb5a68499dd6f944da4cabb3c34c067d55",
-        "size": "2415952766"
-      }
-    },
-    "windows-x86_64": {
-      "cuda11": {
-        "md5": "d04087d1a86095dc1cf85de52fbcab12",
-        "relative_path": "tensorrt/10.1.0/zip/TensorRT-10.1.0.27.Windows.win10.cuda-11.8.zip",
-        "sha256": "108a90329d137303d65192589e1ae0066d9a63bf393e861c7caf72cd38e6c717",
-        "size": "1270429150"
-      },
-      "cuda12": {
-        "md5": "5d370bb8d57e970745520b0c49f30f99",
-        "relative_path": "tensorrt/10.1.0/zip/TensorRT-10.1.0.27.Windows.win10.cuda-12.4.zip",
-        "sha256": "2eb98008944945377eb328871a308704e95bf3bb295fc548784c6da41a70bbed",
-        "size": "1269294617"
-      }
-    }
-  }
-}
diff --git a/pkgs/by-name/cu/cuda-redist-lib/tensorrt/redistrib_10.2.0.json b/pkgs/by-name/cu/cuda-redist-lib/tensorrt/redistrib_10.2.0.json
deleted file mode 100644
index 54119063c0be..000000000000
--- a/pkgs/by-name/cu/cuda-redist-lib/tensorrt/redistrib_10.2.0.json
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  "release_date": "2024-06-28",
-  "release_label": "10.2.0",
-  "release_product": "tensorrt",
-  "tensorrt": {
-    "name": "NVIDIA TensorRT",
-    "license": "TensorRT",
-    "version": "10.2.0.19",
-    "cuda_variant": ["11", "12"],
-    "linux-sbsa": {
-      "cuda12": {
-        "md5": "b25f83d0cc2a2984f120e94f7d7b9d49",
-        "relative_path": "tensorrt/10.2.0/tars/TensorRT-10.2.0.19.Ubuntu-22.04.aarch64-gnu.cuda-12.5.tar.gz",
-        "sha256": "be2e5c9427d5df818143c791b21514ab96087512deb2e8ed428e79d5cbf779dd",
-        "size": "2423326645"
-      }
-    },
-    "linux-x86_64": {
-      "cuda11": {
-        "md5": "6b592611baed8bf61e6d0cf3a5f0eeb8",
-        "relative_path": "tensorrt/10.2.0/tars/TensorRT-10.2.0.19.Linux.x86_64-gnu.cuda-11.8.tar.gz",
-        "sha256": "d8bc569e5801abf8d388820712afa13a9b6b3c75ce72c805cb4cac42eadf7c4d",
-        "size": "4331498525"
-      },
-      "cuda12": {
-        "md5": "b677e49afb760962c7e4e0120c589eba",
-        "relative_path": "tensorrt/10.2.0/tars/TensorRT-10.2.0.19.Linux.x86_64-gnu.cuda-12.5.tar.gz",
-        "sha256": "885ba84087d9633e07cdaf76b022a99c7460fbe42b487cabec6524409af2591b",
-        "size": "4341436891"
-      }
-    },
-    "windows-x86_64": {
-      "cuda11": {
-        "md5": "02fd3fa8a9a9aa6282d61c113ade3c98",
-        "relative_path": "tensorrt/10.2.0/zip/TensorRT-10.2.0.19.Windows.win10.cuda-11.8.zip",
-        "sha256": "846c83ea1bdef4c4f6b3c797d43b6545016dffb81cc0e1780c98465c8ecfec1c",
-        "size": "1278939362"
-      },
-      "cuda12": {
-        "md5": "70282ec501c9e395a3ffdd0d2baf9d95",
-        "relative_path": "tensorrt/10.2.0/zip/TensorRT-10.2.0.19.Windows.win10.cuda-12.5.zip",
-        "sha256": "4a9c6e279fd36559551a6d88e37d835db5ebdc950246160257b0b538960e57fa",
-        "size": "1281366141"
-      }
-    }
-  }
-}
diff --git a/pkgs/by-name/cu/cuda-redist-lib/tensorrt/redistrib_10.3.0.json b/pkgs/by-name/cu/cuda-redist-lib/tensorrt/redistrib_10.3.0.json
deleted file mode 100644
index 7c963d78a277..000000000000
--- a/pkgs/by-name/cu/cuda-redist-lib/tensorrt/redistrib_10.3.0.json
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  "release_date": "2024-08-05",
-  "release_label": "10.3.0",
-  "release_product": "tensorrt",
-  "tensorrt": {
-    "name": "NVIDIA TensorRT",
-    "license": "TensorRT",
-    "version": "10.3.0.26",
-    "cuda_variant": ["11", "12"],
-    "linux-aarch64": {
-      "cuda12": {
-        "md5": "af0f7c7782b173d0f9ac40e317fd1246",
-        "relative_path": "tensorrt/10.3.0/tars/TensorRT-10.3.0.26.l4t.aarch64-gnu.cuda-12.6.tar.gz",
-        "sha256": "35e7e7bf0a6b8e1a3429d9d2bcdbf6ce30d44683d5d78abab9fcc52bfbe9638a",
-        "size": "671329868"
-      }
-    },
-    "linux-sbsa": {
-      "cuda12": {
-        "md5": "2c0f9aff36e2f69734bd3be4bc338283",
-        "relative_path": "tensorrt/10.3.0/tars/TensorRT-10.3.0.26.Ubuntu-22.04.aarch64-gnu.cuda-12.5.tar.gz",
-        "sha256": "f0cd77ccab9137281e324aa95037355c5e5ce150cc102238dee016219b5dc713",
-        "size": "2443045156"
-      }
-    },
-    "linux-x86_64": {
-      "cuda11": {
-        "md5": "6b522fec426833d5e920384b64e9f0f8",
-        "relative_path": "tensorrt/10.3.0/tars/TensorRT-10.3.0.26.Linux.x86_64-gnu.cuda-11.8.tar.gz",
-        "sha256": "d4ef53c2550fd1e2ea4e8cccb39dc479f9a3ae289a1e3c5be00e0622e37d8ef7",
-        "size": "4371280787"
-      },
-      "cuda12": {
-        "md5": "78e2e5657f878c8e639775bcddc5ac92",
-        "relative_path": "tensorrt/10.3.0/tars/TensorRT-10.3.0.26.Linux.x86_64-gnu.cuda-12.5.tar.gz",
-        "sha256": "adff1cd5abe5d87013806172351e58fd024e5bf0fc61d49ef4b84cd38ed99081",
-        "size": "4381146404"
-      }
-    },
-    "windows-x86_64": {
-      "cuda11": {
-        "md5": "31fc8eb9ebcb150cafca3f1e4cef5933",
-        "relative_path": "tensorrt/10.3.0/zip/TensorRT-10.3.0.26.Windows.win10.cuda-11.8.zip",
-        "sha256": "f1e92c22750361cf77b78aebdc889294a4ba6801b14830523b9937edb6060f70",
-        "size": "1287931706"
-      },
-      "cuda12": {
-        "md5": "fd77ed55b40611b66e4313633aab76d3",
-        "relative_path": "tensorrt/10.3.0/zip/TensorRT-10.3.0.26.Windows.win10.cuda-12.5.zip",
-        "sha256": "2bb4bcb79e8c33575816d874b0512ea28c302af1c06ee6d224da71aa182f75e0",
-        "size": "1290368418"
-      }
-    }
-  }
-}
diff --git a/pkgs/by-name/cu/cuda-redist-lib/tensorrt/redistrib_10.4.0.json b/pkgs/by-name/cu/cuda-redist-lib/tensorrt/redistrib_10.4.0.json
deleted file mode 100644
index bdd13b600ee0..000000000000
--- a/pkgs/by-name/cu/cuda-redist-lib/tensorrt/redistrib_10.4.0.json
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  "release_date": "2024-09-03",
-  "release_label": "10.4.0",
-  "release_product": "tensorrt",
-  "tensorrt": {
-    "name": "NVIDIA TensorRT",
-    "license": "TensorRT",
-    "version": "10.4.0.26",
-    "cuda_variant": ["11", "12"],
-    "linux-aarch64": {
-      "cuda12": {
-        "md5": "98b7b57ff79413c4f0811f7b46933fdf",
-        "relative_path": "tensorrt/10.4.0/tars/TensorRT-10.4.0.26.l4t.aarch64-gnu.cuda-12.6.tar.gz",
-        "sha256": "bf6a5bd6899d1ab2a5137a9a26c0cfc2472109a8e10fafef283871ea150dcd76",
-        "size": "646175572"
-      }
-    },
-    "linux-sbsa": {
-      "cuda12": {
-        "md5": "13a80badfcb9dfd6c47010224d7f9ff2",
-        "relative_path": "tensorrt/10.4.0/tars/TensorRT-10.4.0.26.Ubuntu-24.04.aarch64-gnu.cuda-12.6.tar.gz",
-        "sha256": "1fe1061a0a33522b12fbc8ba5cea35a49acff93b5cf11161e3f20cf8019f3951",
-        "size": "2492939497"
-      }
-    },
-    "linux-x86_64": {
-      "cuda11": {
-        "md5": "adccea05815528d6416b1236cd9a0133",
-        "relative_path": "tensorrt/10.4.0/tars/TensorRT-10.4.0.26.Linux.x86_64-gnu.cuda-11.8.tar.gz",
-        "sha256": "7cd001fcb10937a65201f253c2f3fece9eb0957f80977bf39a8952f4ef7ff0bb",
-        "size": "4375427076"
-      },
-      "cuda12": {
-        "md5": "f485ff3175144c4beaff6a699ea46e1b",
-        "relative_path": "tensorrt/10.4.0/tars/TensorRT-10.4.0.26.Linux.x86_64-gnu.cuda-12.6.tar.gz",
-        "sha256": "cb0273ecb3ba4db8993a408eedd354712301a6c7f20704c52cdf9f78aa97bbdb",
-        "size": "4475083948"
-      }
-    },
-    "windows-x86_64": {
-      "cuda11": {
-        "md5": "5be957f055c222791de684f0cf5b3cdc",
-        "relative_path": "tensorrt/10.4.0/zip/TensorRT-10.4.0.26.Windows.win10.cuda-11.8.zip",
-        "sha256": "a59cafbab4336253ae89cbb5255d7908ffd3673444ce998a1312ceaa771208cb",
-        "size": "1275205568"
-      },
-      "cuda12": {
-        "md5": "5607b4895c707349ac2c096ca1cab85e",
-        "relative_path": "tensorrt/10.4.0/zip/TensorRT-10.4.0.26.Windows.win10.cuda-12.6.zip",
-        "sha256": "3a7de83778b9e9f812fd8901e07e0d7d6fc54ce633fcff2e340f994df2c6356c",
-        "size": "1299970340"
-      }
-    }
-  }
-}
diff --git a/pkgs/development/cuda-modules/redist-index/data/default.nix b/pkgs/development/cuda-modules/redist-index/data/default.nix
index ce11a0448694..02a6384539e6 100644
--- a/pkgs/development/cuda-modules/redist-index/data/default.nix
+++ b/pkgs/development/cuda-modules/redist-index/data/default.nix
@@ -1,13 +1,46 @@
-{ lib, ... }:
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
 let
+  inherit (config.utils) mkRedistURL;
+  inherit (config.types)
+    attrs
+    redistName
+    sriHash
+    version
+    ;
   inherit (lib.attrsets) mapAttrs;
   inherit (lib.options) mkOption;
-  inherit (lib.trivial) const;
-  inherit (lib.types) nonEmptyListOf nonEmptyStr;
+  inherit (lib.trivial) const importJSON;
+  inherit (lib.types) nonEmptyListOf nonEmptyStr package;
+  inherit (pkgs) fetchurl;
 in
 {
   imports = [ ./indices ];
   options.data = mapAttrs (const mkOption) {
+    manifestHashes = {
+      description = "Hashes used to retrieve CUDA manifests";
+      type = attrs redistName (attrs version sriHash);
+      default = importJSON ./manifest-hashes.json;
+    };
+    manifests = {
+      description = "Packages containing CUDA manifests";
+      type = attrs redistName (attrs version package);
+      default = mapAttrs (
+        redistName:
+        mapAttrs (
+          version: hash:
+          fetchurl {
+            pname = "redistrib-${redistName}";
+            url = mkRedistURL redistName "redistrib_${version}.json";
+            inherit hash version;
+          }
+        )
+      ) config.data.manifestHashes;
+    };
     platforms = {
       description = "List of platforms to use in creation of the platform type.";
       type = nonEmptyListOf nonEmptyStr;
diff --git a/pkgs/development/cuda-modules/redist-index/data/manifest-hashes.json b/pkgs/development/cuda-modules/redist-index/data/manifest-hashes.json
new file mode 100644
index 000000000000..2560a29cdfa2
--- /dev/null
+++ b/pkgs/development/cuda-modules/redist-index/data/manifest-hashes.json
@@ -0,0 +1,116 @@
+{
+  "cublasmp": {
+    "0.1.0": "sha256-s+nqAkhVmNPqQQ7FirTWmXOmbIpoOgZ37Eb2etCZFCg=",
+    "0.1.1": "sha256-4b3E9cP3kbDC7kQadyhwJZQY0m5lMI7pRplvTDlIkjQ=",
+    "0.1.2": "sha256-i0v7qLGG6tqrt55aFAQEcEaBptDNm2vRFIKgvPyA3CY=",
+    "0.2.0": "sha256-f7lCZMPWnexItLfnEFEzsUm1tk37VjU16Gwb2ZUcGoI=",
+    "0.2.1": "sha256-K9ooauC+KjmWpAewGmgII3SrtAh6yq9BZeiPfFQyKAU="
+  },
+  "cuda": {
+    "11.4.4": "sha256-Jnwu3HMUQvjYhgoud3cP5Rd1IX4dFS6qyzrVeu9QgkQ=",
+    "11.5.2": "sha256-6msVdiGMjzFj+Q6KsjncbKKKH5yru/9dg9ErA2SX8G4=",
+    "11.6.2": "sha256-7LZJZdZpCtxT8eOD3G3aawVH1uJ59AqvdwHwd0ATr4I=",
+    "11.7.1": "sha256-0AEkyZWpqfihFYqVgOGlAycYIeRPFWEVwOTtoRqD/MM=",
+    "11.8.0": "sha256-lBqVCkqzuVMRxQ33s8i8qXPgzdp2/C9LRW0tXk2sAoE=",
+    "12.0.1": "sha256-FO3+lBlYIS0YT6yXiQ3dLl6wU4P/NgHifzeoUUohX+8=",
+    "12.1.1": "sha256-uv6jy4Okz1x2Tu7cqsAEDQ08XbP5p0VQ2g57asJNN4w=",
+    "12.2.2": "sha256-CRy/lO1Z6gcmSqDZMdiKk4DqKferKG635f/RoALEjpo=",
+    "12.3.2": "sha256-G26s8zXdSYA2M/7VPvJh1iwZPlpW7uUBnn0vY0455+8=",
+    "12.4.1": "sha256-nNgV87ccLjaG7yIZt3lLgQRPnc76qOIdrPy1vE2TGJI=",
+    "12.5.1": "sha256-ernHYBSuSQf6G1FzivWZYHpf2Mo6XEu0w7MTOMxkKpM=",
+    "12.6.1": "sha256-It3+uBpvnO5KcIouO02xw2x9sKHaofM/nH8vEqHnkN4="
+  },
+  "cudnn": {
+    "8.5.0": "sha256-AfFFpv0daApkNXenrIMXurCy+I/Sznk/oKmajEgDoGY=",
+    "8.6.0": "sha256-f29QvtT9ghbcENbvUFdx3A7MmczoE5k6tAXLUHoh1R0=",
+    "8.7.0": "sha256-J8alYxUuPSI66vIVoMRooWfS0g6FKUoBW2FLynYlUEU=",
+    "8.8.0": "sha256-AIhlk1xE3NsqiOVSLehBuz1D6IbFt5DxJeVtPobtheA=",
+    "8.8.1": "sha256-8XdNhGtRZImMql0uMl9EqOtwag1q1+MxSkmHJBfVT6A=",
+    "8.9.0": "sha256-/l+dhZjrMkA/wBp+9eEr+YOHVUGn9h5FSMtjrAxV9OE=",
+    "8.9.1": "sha256-QmZni7X1SMHcYHDGiLNEAtBgltFokadAoOwCQcPTgrs=",
+    "8.9.2": "sha256-4VenfJfNdMn9pq9KPu80v9/u0tvwu12W6jPJmhbZZas=",
+    "8.9.3": "sha256-Gg7m120TamwiMlAiTCDMB9xjJPit+/HI0rskBa7IKno=",
+    "8.9.4": "sha256-bQFMFbrv5F8FiLoQLao9CAV4E4wlNgdl/p4qcZCMe3c=",
+    "8.9.5": "sha256-UiM/1Ws+9J5pwBEi16G8V3jMTDT7vR2/U6QSAibZUsI=",
+    "8.9.6": "sha256-YGnvkqK5uxjOv7yUSWS9KwJLdvLCw1pDgSmC4LxFzww=",
+    "8.9.7": "sha256-UoP4ZGd1+YGG4n2ASxngCfBYlmlgxDCoSzRCFfaCiYY=",
+    "9.0.0": "sha256-QwLm/7iAblblbT3WN6RbgPeX06J05cBhgNWAwgmGlow=",
+    "9.1.0": "sha256-OfPPF4mkb/ffcsQQLQJA2KhpO+0JN/L5fM9v6PA/pmw=",
+    "9.1.1": "sha256-0i1WlAXlaD/45WPQDW6MJ+XmqQLFZMI9dSsiqLiz/iA=",
+    "9.2.0": "sha256-aFLrJ5uV0rV3X3p3N+wTO+0FkQf4Y83YWI865vE+rdc=",
+    "9.2.1": "sha256-mkGYxZsuZrKxFac26+Tcjz3G14Fhu0lHAvgk2o/He5k=",
+    "9.3.0": "sha256-0X2aeHg2VzZ1hVApTwPmM6CwI77Ieb8XM0m/s0eBly4=",
+    "9.4.0": "sha256-buqvxcw9S7Lyg+YpjkxV1MWdfIPF2f2HIaLA5VruTlQ="
+  },
+  "cudss": {
+    "0.1.0": "sha256-HU0Xvj6TZVSqjvD4vIH1tCpJi3lw/d91CsUptMM82ys=",
+    "0.2.0": "sha256-NXkZYTO1oICfsacFN9B8NAxLfW5rwYyBrGnEEdOxxkI=",
+    "0.2.1": "sha256-ffvibCpTLtPv9G6k1vL+rCVKIhXJ1X/o/+UCPlvXYwM=",
+    "0.3.0": "sha256-0Kt0ssI0DJvPCsnUGl/HOnOMIspzdPlaaQv2C3MUXFo="
+  },
+  "cuquantum": {
+    "0.1.0": "sha256-WgrAfhxrxlPFWSIrWyzGKw6grMCi9CRVdN41EMkr6nU=",
+    "22.03.0": "sha256-s6lK6dL4WJcNuVdwtYzkiKoKQ+x9yOApgu+rZh5hxZ0=",
+    "22.05.0": "sha256-L6vSdiXWlrP99rAE+Wi+UGwBMytX/Ba47Opg/MAWvkE=",
+    "22.07.0": "sha256-KmOBS1Tx3FfDhJ8ioaQgjjYKv0yFg+1bob0g50JLo4c=",
+    "22.07.1": "sha256-x+mdTlDXWj1q3SgUr0xYQoBG1R4RYHuv1HzxZkKHjb0=",
+    "22.11.0": "sha256-/YOLr+SrL8FY5ah1pKkt0BbatKTsN/ijhq4JQJpTLyE=",
+    "23.03.0": "sha256-I6jbPk9FTbF+37jA2kzJlLIQLGloXDWTZTyQWZ01u6k=",
+    "23.06.0": "sha256-FU54pa7cdR2qOUyfazAkU7OfpYwo9wonkynnJlV/B88=",
+    "23.06.1": "sha256-kCMPo5oAeFH4xXYAvT/GiLvXh1FVsEi/malu9UNkQic=",
+    "23.10.0": "sha256-Z/Ljxrn4wrTdLb+4gCW/BFpXcQOg4ucP7N9uLQM1xtc=",
+    "24.03.0": "sha256-AZaAJ0ciOu82NvI8i2aMnge6fjVXvPcTOMmjwvSsP0Y=",
+    "24.08.0": "sha256-yPBj5uT0o/r5+KbGs440xfFhBB8f3ccUBnQyr3NSOYw="
+  },
+  "cusolvermp": {
+    "0.4.3": "sha256-694dclE+0ABS6mlTOev4NarCrCVDvcfRbmE0TEXsI2U=",
+    "0.5.0": "sha256-ij4yJk7/oAX84r81qkXrkbcJDiVEPrC1qoJFMuyNTLg=",
+    "0.5.1": "sha256-UBKMnMJwQDxgNyMzLximMZ9TyjHiLXgjp422Byhm0BA="
+  },
+  "cusparselt": {
+    "0.3.0": "sha256-dvsLGpPT0+bmkXEDC3wMsts/sF5mscNnplPf85pYIKg=",
+    "0.4.0": "sha256-xLtIgS/1e5m6rQzCtowoBh6SnBJigrjemL+YI1ro2X8=",
+    "0.5.0": "sha256-x0gjsttilp2aXctHzZJ8UeLzaoLU4v/SeQwW9ehdeLI=",
+    "0.5.1": "sha256-A/7p6Va1mJoPlqhvXmPRtaHv3YYGiEuTyOXNxCw6PKg=",
+    "0.5.2": "sha256-QMjdBY9leJpDDSj1g6CrE2eU1HNrv49o/1Mf7QfC+PY=",
+    "0.6.0": "sha256-OAcSeGTYb3YFEnLhm1OA4ctwnO9t1wq3ud1+S7zrOJQ=",
+    "0.6.1": "sha256-SspjMa/C2fzdZHhvqi0jRMKOfCkGH4d/Rvr6YSxGbdA=",
+    "0.6.2": "sha256-nQARo8qV3lseb/8gfhBqk2GGNcy34AI15WPvUGRkp3w="
+  },
+  "cutensor": {
+    "1.3.2": "sha256-KW1VZmuKz6hVszn9JS4xFsNzmYKQGLfWp1zGHZU7fe4=",
+    "1.3.3": "sha256-xQjOnoKkk7ouKcve9EgxG1mWML5FxFhTKLBLDsJv7mY=",
+    "1.4.0": "sha256-Quf+mmD66IXEksHpaJfeCxQLROOs58zzGDHMwHciUpI=",
+    "1.5.0": "sha256-Tf6sJH5QHFaJqa7WAnsJW9NlVtoAbh4UKrcUli3lOxs=",
+    "1.6.0": "sha256-4VUxQjeU/wfhgGXX2uXc0C2zAA3zsUJPDoosmKVmZaE=",
+    "1.6.1": "sha256-9FHh5wln+tOsYr6bUnV7NeQY6+l+TQNjJ4V/yluaO1I=",
+    "1.6.2": "sha256-Ap0kUNO+/8rFyo2xE5rZLD3f4yX2MTmhM8cEdBzxfoQ=",
+    "1.7.0": "sha256-jRpT4Gb0lFG8oNEv+6cPd+14rQ2Kp7NpGXh2siMDcC4=",
+    "2.0.0": "sha256-ASHqLWUN8XVINNjCAWiBEa3o+rqGIi/qCv+iQfQtTBQ=",
+    "2.0.1": "sha256-MnKEh22Q2h7u8C3fXIJP6wcKf+fAtgoFUeDX78CC4k8=",
+    "2.0.2.1": "sha256-XeGcpsPt1eYYqwraEbeOQSdxN5Eb9mq5Xv3QBYOApck="
+  },
+  "nvjpeg2000": {
+    "0.5.0": "sha256-1SBAKVtY7GdPXQNXshaAu7unPB+XFJq2kGOuB+sxRFA=",
+    "0.6.0": "sha256-qbRALLjQ/aqfLZx8MjpirNUAaZL/sLEf2zuk2ggWRPo=",
+    "0.7.0": "sha256-eHzBgwPLfxAAbv45ECV7uSH+3x09kaXBxvPYDITjRfc=",
+    "0.7.5": "sha256-ZfiHGT8hKk/QOw/YKTJuqIYhz/IXP7lkOR9vwUK5NQs=",
+    "0.8.0": "sha256-jl2GoSXt+otQAai3yLRHMCrWkB6SFY5eOp+yIVniIZA="
+  },
+  "nvpl": {
+    "23.11": "sha256-NLL1MFiYAa7lQHiWPTsbGLcDKP8BCf3QNrRo8umTRm0=",
+    "24.03": "sha256-sEOima07m9uu2Dly87JosAR/jSnzjXitG2N7FS5SILw=",
+    "24.7": "sha256-ndYuu5SjHRTAQoITouQqBfMcyCY2decaka/4QfxLNYg="
+  },
+  "nvtiff": {
+    "0.3.0": "sha256-SgifVf+g3zSSPYikXvFyxF6HQIHrJ7lsyrNhrlwM4pg=",
+    "0.3.1": "sha256-gAw9Zvbv09XBY4GDl3Y42SAeWgoeKHqRbSbO+RoMMwE="
+  },
+  "tensorrt": {
+    "10.0.1": "sha256-96ZoQQd7CCk9osaTRj8/F6BxRHAYzBFGsgHRuN7Src8=",
+    "10.1.0": "sha256-nnPqAItOnq3Zu4SHLPVgYvdbker8qISV1jtmR035WOg=",
+    "10.2.0": "sha256-ZdJ9Ah7esFTkLTyX3Ip7D6BiiiuOOAHnyMUJf9jnRUs=",
+    "10.3.0": "sha256-GZygJ9FnTpSwHEjz6nuScTeCQNPa52A+vJloQGOOsmI=",
+    "10.4.0": "sha256-yYEp3AA3PDCN3j4UXcmITd88dfdrS/hZVjoIQ7scuRU="
+  }
+}
diff --git a/pkgs/development/python-modules/cuda-redist-lib/.gitignore b/pkgs/development/python-modules/cuda-redist-lib/.gitignore
new file mode 100644
index 000000000000..95cbd0f0a2c9
--- /dev/null
+++ b/pkgs/development/python-modules/cuda-redist-lib/.gitignore
@@ -0,0 +1,2 @@
+.ruff_cache
+__pycache__
\ No newline at end of file
diff --git a/pkgs/development/python-modules/cuda-redist-lib/README.md b/pkgs/development/python-modules/cuda-redist-lib/README.md
new file mode 100644
index 000000000000..326f8075a658
--- /dev/null
+++ b/pkgs/development/python-modules/cuda-redist-lib/README.md
@@ -0,0 +1,30 @@
+# `cuda-redist-lib`
+
+## Roadmap
+
+- \[ \] Improve dependency resolution by being less strict with versions.
+- \[ \] Further documentation.
+- \[ \] Test cases.
+
+## Overview
+
+This package provides library functions which help maintain the CUDA redistributable packages in Nixpkgs. It is meant to be used as part of the process of updating the manifests or supported CUDA versions in Nixpkgs. It is not meant to be used directly by users.
+
+### `mk-index-of-sha256-and-relative-path`
+
+Available as the default executable of `cuda-redist-lib`, the `mk-index-of-sha256-and-relative-path` script retrieves and processes the manifests from NVIDIA's website. 
+
+> [!Note]
+>
+> The `tensorrt` directory contains hand-made manifests meant to mimic the structure of NVIDIA's manifests for their other redistributables. They add TensorRT to the generated index.
+
+The result is a deeply-nested JSON object where the keys are various fields, and the leaves of the tree are the SRI hashes of the tarballs and the relative path to the tarball, if we cannot reconstruct it from the context of the tree. The result is written to `pkgs/development/cuda-modules/redist-index/data/indices/sha256-and-relative-path.json`, as is required by the `mk-index-of-package-info` script packaged in `pkgs/by-name/cu/cuda-redist-index`. 
+
+## Usage
+
+Make or update the indices with (from the root directory of Nixpkgs):
+
+```bash
+nix run --builders "" --offline -L .#cuda-redist-lib
+git add pkgs/development/cuda-modules/redist-index/data/indices/sha256-and-relative-path.json
+```
diff --git a/pkgs/development/python-modules/cuda-redist-lib/cuda_redist_lib/__init__.py b/pkgs/development/python-modules/cuda-redist-lib/cuda_redist_lib/__init__.py
new file mode 100644
index 000000000000..e69de29bb2d1
diff --git a/pkgs/development/python-modules/cuda-redist-lib/cuda_redist_lib/cmd/__init__.py b/pkgs/development/python-modules/cuda-redist-lib/cuda_redist_lib/cmd/__init__.py
new file mode 100644
index 000000000000..e69de29bb2d1
diff --git a/pkgs/development/python-modules/cuda-redist-lib/cuda_redist_lib/cmd/mk_index_of_sha256_and_relative_path.py b/pkgs/development/python-modules/cuda-redist-lib/cuda_redist_lib/cmd/mk_index_of_sha256_and_relative_path.py
new file mode 100644
index 000000000000..fb7d8b8fea90
--- /dev/null
+++ b/pkgs/development/python-modules/cuda-redist-lib/cuda_redist_lib/cmd/mk_index_of_sha256_and_relative_path.py
@@ -0,0 +1,55 @@
+import json
+from argparse import ArgumentParser, Namespace
+from pathlib import Path
+
+from cuda_redist_lib.index import mk_index
+
+
+def setup_argparse() -> ArgumentParser:
+    parser = ArgumentParser(description="Generate the index of sha256 and relative path for the cuda redist lib")
+    _ = parser.add_argument(
+        "--tensorrt-manifest-dir",
+        type=Path,
+        help="The directory of the tensorrt manifests",
+        required=True,
+    )
+    _ = parser.add_argument(
+        "--output",
+        type=Path,
+        help="The output file",
+        required=False,
+        default=Path(".")
+        / "pkgs"
+        / "development"
+        / "cuda-modules"
+        / "redist-index"
+        / "data"
+        / "indices"
+        / "sha256-and-relative-path.json",
+    )
+    return parser
+
+
+def main() -> None:
+    parser = setup_argparse()
+    args: Namespace = parser.parse_args()
+    tensorrt_manifest_dir: Path = args.tensorrt_manifest_dir
+    output: Path = args.output
+
+    with open(output, "w", encoding="utf-8") as file:
+        json.dump(
+            mk_index(tensorrt_manifest_dir).model_dump(
+                by_alias=True,
+                exclude_none=True,
+                exclude_unset=True,
+                mode="json",
+            ),
+            file,
+            indent=2,
+            sort_keys=True,
+        )
+        file.write("\n")
+
+
+if __name__ == "__main__":
+    main()
diff --git a/pkgs/development/python-modules/cuda-redist-lib/cuda_redist_lib/cmd/regen_manifest_hashes.py b/pkgs/development/python-modules/cuda-redist-lib/cuda_redist_lib/cmd/regen_manifest_hashes.py
new file mode 100644
index 000000000000..15c0b1df3e46
--- /dev/null
+++ b/pkgs/development/python-modules/cuda-redist-lib/cuda_redist_lib/cmd/regen_manifest_hashes.py
@@ -0,0 +1,52 @@
+import json
+from argparse import ArgumentParser, Namespace
+from pathlib import Path
+
+from cuda_redist_lib.extra_types import RedistNames
+from cuda_redist_lib.manifest import (
+    get_nvidia_manifest_str,
+    get_nvidia_manifest_versions,
+)
+from cuda_redist_lib.utilities import mk_sri_hash
+
+
+def setup_argparse() -> ArgumentParser:
+    parser = ArgumentParser(description="Generate the index of SRI hashes for each CUDA redistributable manifest")
+    _ = parser.add_argument(
+        "--tensorrt-manifest-dir",
+        type=Path,
+        help="The directory of the tensorrt manifests",
+        required=True,
+    )
+    _ = parser.add_argument(
+        "--output",
+        type=Path,
+        help="The output file",
+        required=False,
+        default=Path(".") / "pkgs" / "development" / "cuda-modules" / "redist-index" / "data" / "manifest-hashes.json",
+    )
+    return parser
+
+
+def main() -> None:
+    parser = setup_argparse()
+    args: Namespace = parser.parse_args()
+    tensorrt_manifest_dir: Path = args.tensorrt_manifest_dir
+    output: Path = args.output
+
+    d = {
+        redist_name: {
+            version: mk_sri_hash(get_nvidia_manifest_str(redist_name, version, tensorrt_manifest_dir))
+            for version in get_nvidia_manifest_versions(redist_name, tensorrt_manifest_dir)
+        }
+        for redist_name in RedistNames
+    }
+
+    with open(output, mode="w", encoding="utf-8") as file:
+        json.dump(
+            d,
+            file,
+            indent=2,
+            sort_keys=True,
+        )
+        file.write("\n")
diff --git a/pkgs/development/python-modules/cuda-redist-lib/cuda_redist_lib/extra_pydantic.py b/pkgs/development/python-modules/cuda-redist-lib/cuda_redist_lib/extra_pydantic.py
new file mode 100644
index 000000000000..74ffb4a8d643
--- /dev/null
+++ b/pkgs/development/python-modules/cuda-redist-lib/cuda_redist_lib/extra_pydantic.py
@@ -0,0 +1,108 @@
+# NOTE: Open bugs in Pydantic like https://github.com/pydantic/pydantic/issues/8984 prevent the full switch to the type
+# keyword introduced in Python 3.12.
+from collections.abc import ItemsView, Iterator, KeysView, Mapping, Sequence, ValuesView
+from functools import partial
+from typing import (
+    Any,
+    Final,
+    overload,
+)
+
+from pydantic import BaseModel, ConfigDict, DirectoryPath, FilePath, HttpUrl, RootModel, TypeAdapter
+from pydantic.alias_generators import to_camel
+
+ModelConfig: Final[ConfigDict] = ConfigDict(
+    alias_generator=to_camel,
+    populate_by_name=True,
+    revalidate_instances="always",
+    strict=True,
+    validate_assignment=True,
+    validate_default=True,
+)
+
+ModelConfigForbidExtra: Final[ConfigDict] = ModelConfig | ConfigDict(extra="forbid")
+
+ModelConfigAllowExtra: Final[ConfigDict] = ModelConfig | ConfigDict(extra="allow")
+
+# NOTE: pydantic.errors.PydanticUserError: Cannot use `config` when the type is a BaseModel, dataclass or TypedDict.
+# These types can have their own config and setting the config via the `config` parameter to TypeAdapter will not
+# override it, thus the `config` you passed to TypeAdapter becomes meaningless, which is probably not what you want.
+PydanticTypeAdapter: Final[partial[TypeAdapter[Any]]] = partial(TypeAdapter, config=ModelConfig)
+
+FilePathTA: Final[TypeAdapter[FilePath]] = PydanticTypeAdapter(FilePath)
+DirectoryPathTA: Final[TypeAdapter[DirectoryPath]] = PydanticTypeAdapter(DirectoryPath)
+HttpUrlTA: Final[TypeAdapter[HttpUrl]] = PydanticTypeAdapter(HttpUrl)
+
+
+class PydanticSequence[T](RootModel[Sequence[T]]):
+    """
+    Root model for a sequence.
+    """
+
+    model_config = ModelConfig
+
+    root: Sequence[T]
+
+    def __len__(self) -> int:
+        return self.root.__len__()
+
+    def __getitem__(self, index: int) -> T:
+        return self.root.__getitem__(index)
+
+    def __iter__(self) -> Iterator[T]:  # pyright: ignore[reportIncompatibleMethodOverride]
+        return self.root.__iter__()
+
+    def __contains__(self, item: T) -> bool:
+        return self.root.__contains__(item)
+
+
+class PydanticMapping[K, V](RootModel[Mapping[K, V]]):
+    """
+    Root model for a mapping.
+    """
+
+    model_config = ModelConfig
+
+    root: Mapping[K, V]
+
+    @overload
+    def get(self, __key: K) -> V | None: ...
+
+    @overload
+    def get(self, __key: K, __default: V) -> V: ...
+
+    @overload
+    def get[T](self, __key: K, __default: T) -> V | T: ...
+
+    def get[T](self, key: K, default: T = None) -> V | T:  # pyright: ignore[reportInconsistentOverload]
+        "D.get(k[,d]) -> D[k] if k in D, else d.  d defaults to None."
+        return self.root.get(key, default)
+
+    def keys(self) -> KeysView[K]:
+        "D.keys() -> a set-like object providing a view on D's keys"
+        return KeysView(self.root)
+
+    def items(self) -> ItemsView[K, V]:
+        "D.items() -> a set-like object providing a view on D's items"
+        return ItemsView(self.root)
+
+    def values(self) -> ValuesView[V]:
+        "D.values() -> an object providing a view on D's values"
+        return ValuesView(self.root)
+
+    def __len__(self) -> int:
+        return self.root.__len__()
+
+    def __contains__(self, key: K) -> bool:
+        return self.root.__contains__(key)
+
+    def __getitem__(self, key: K) -> V:
+        return self.root.__getitem__(key)
+
+
+class PydanticObject(BaseModel):
+    """
+    Base model.
+    """
+
+    model_config = ModelConfigForbidExtra
diff --git a/pkgs/development/python-modules/cuda-redist-lib/cuda_redist_lib/extra_types.py b/pkgs/development/python-modules/cuda-redist-lib/cuda_redist_lib/extra_types.py
new file mode 100644
index 000000000000..9ff910320f35
--- /dev/null
+++ b/pkgs/development/python-modules/cuda-redist-lib/cuda_redist_lib/extra_types.py
@@ -0,0 +1,146 @@
+# NOTE: Open bugs in Pydantic like https://github.com/pydantic/pydantic/issues/8984 prevent the full switch to the type
+# keyword introduced in Python 3.12.
+from collections.abc import Set
+from typing import (
+    Annotated,
+    Final,
+    Literal,
+    get_args,
+)
+
+from pydantic import Field, TypeAdapter
+
+from cuda_redist_lib.extra_pydantic import PydanticTypeAdapter
+
+type IgnoredRedistPlatform = Literal["windows-x86_64"]
+IgnoredRedistPlatforms: Final[Set[IgnoredRedistPlatform]] = set(get_args(IgnoredRedistPlatform.__value__))
+
+type RedistPlatform = Literal[
+    "source",  # Source-agnostic
+    "linux-aarch64",
+    "linux-ppc64le",
+    "linux-sbsa",
+    "linux-x86_64",
+]
+RedistPlatforms: Final[Set[RedistPlatform]] = set(get_args(RedistPlatform.__value__))
+
+type RedistName = Literal[
+    "cublasmp",
+    "cuda",
+    "cudnn",
+    "cudss",
+    "cuquantum",
+    "cusolvermp",
+    "cusparselt",
+    "cutensor",
+    # NOTE: Some of the earlier manifests don't follow our scheme.
+    # "nvidia-driver"
+    "nvjpeg2000",
+    "nvpl",
+    "nvtiff",
+    # TensorRT is a special case.
+    "tensorrt",
+]
+RedistNames: Final[Set[RedistName]] = set(get_args(RedistName.__value__))
+
+RedistUrlPrefix: Final[str] = "https://developer.download.nvidia.com/compute"
+
+type Md5 = Annotated[
+    str,
+    Field(
+        description="An MD5 hash.",
+        examples=["0123456789abcdef0123456789abcdef"],
+        pattern=r"[0-9a-f]{32}",
+    ),
+]
+Md5TA: Final[TypeAdapter[Md5]] = PydanticTypeAdapter(Md5)
+
+type Sha256 = Annotated[
+    str,
+    Field(
+        description="A SHA256 hash.",
+        examples=["0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef"],
+        pattern=r"[0-9a-f]{64}",
+    ),
+]
+Sha256TA: Final[TypeAdapter[Sha256]] = PydanticTypeAdapter(Sha256)
+
+type SriHash = Annotated[
+    str,
+    Field(
+        description="An SRI hash.",
+        examples=["sha256-LxcXgwe1OCRfwDsEsNLIkeNsOcx3KuF5Sj+g2dY6WD0="],
+        pattern=r"(?<algorithm>md5|sha1|sha256|sha512)-[A-Za-z0-9+/]+={0,2}",
+    ),
+]
+SriHashTA: Final[TypeAdapter[SriHash]] = PydanticTypeAdapter(SriHash)
+
+type CudaVariant = Annotated[
+    str,
+    Field(
+        description="A CUDA variant (only including major versions).",
+        examples=["cuda10", "cuda11", "cuda12"],
+        pattern=r"cuda\d+",
+    ),
+]
+CudaVariantTA: Final[TypeAdapter[CudaVariant]] = PydanticTypeAdapter(CudaVariant)
+
+type PackageName = Annotated[
+    str,
+    Field(
+        description="The name of a package.",
+        examples=["cublasmp", "cuda", "cudnn", "cudss", "cuquantum", "cusolvermp", "cusparselt", "cutensor"],
+        pattern=r"[_a-z]+",
+    ),
+]
+PackageNameTA: Final[TypeAdapter[PackageName]] = PydanticTypeAdapter(PackageName)
+
+type Date = Annotated[
+    str,
+    Field(
+        description="A date in the format YYYY-MM-DD.",
+        examples=["2022-01-01", "2022-12-31"],
+        pattern=r"\d{4}-\d{2}-\d{2}",
+    ),
+]
+DateTA: Final[TypeAdapter[Date]] = PydanticTypeAdapter(Date)
+
+type MajorVersion = Annotated[
+    str,
+    Field(
+        description="A major version number.",
+        examples=["10", "11", "12"],
+        pattern=r"\d+",
+    ),
+]
+MajorVersionTA: Final[TypeAdapter[MajorVersion]] = PydanticTypeAdapter(MajorVersion)
+
+type Version = Annotated[
+    str,
+    Field(
+        description="A version number with two-to-four components.",
+        examples=["11.0.3", "450.00.1", "22.01.03"],
+        pattern=r"\d+(?:\.\d+){1,3}",
+    ),
+]
+VersionTA: Final[TypeAdapter[Version]] = PydanticTypeAdapter(Version)
+
+type LibSoName = Annotated[
+    str,
+    Field(
+        description="The name of a shared object file.",
+        examples=["libcuda.so", "libcuda.so.1", "libcuda.so.1.2.3"],
+        pattern=r"\.so(?:\.\d+)*$",
+    ),
+]
+LibSoNameTA: TypeAdapter[LibSoName] = PydanticTypeAdapter(LibSoName)
+
+type CudaArch = Annotated[
+    str,
+    Field(
+        description="A CUDA architecture name.",
+        examples=["sm_35", "sm_50", "sm_60", "sm_70", "sm_75", "sm_80", "sm_86", "sm_90a"],
+        pattern=r"^sm_\d+[a-z]?$",
+    ),
+]
+CudaArchTA: TypeAdapter[CudaArch] = PydanticTypeAdapter(CudaArch)
diff --git a/pkgs/development/python-modules/cuda-redist-lib/cuda_redist_lib/index.py b/pkgs/development/python-modules/cuda-redist-lib/cuda_redist_lib/index.py
new file mode 100644
index 000000000000..0ff5dcaec273
--- /dev/null
+++ b/pkgs/development/python-modules/cuda-redist-lib/cuda_redist_lib/index.py
@@ -0,0 +1,182 @@
+# NOTE: Open bugs in Pydantic like https://github.com/pydantic/pydantic/issues/8984 prevent the full switch to the type
+# keyword introduced in Python 3.12.
+from collections.abc import Mapping
+from logging import Logger
+from pathlib import Path
+from typing import (
+    Final,
+    Self,
+    TypeAlias,
+)
+
+from cuda_redist_lib.extra_pydantic import PydanticMapping, PydanticObject
+from cuda_redist_lib.extra_types import (
+    CudaVariant,
+    PackageName,
+    RedistName,
+    RedistNames,
+    RedistPlatform,
+    Sha256,
+    Version,
+)
+from cuda_redist_lib.logger import get_logger
+from cuda_redist_lib.manifest import (
+    NvidiaManifest,
+    NvidiaPackage,
+    NvidiaReleaseV2,
+    NvidiaReleaseV3,
+    get_nvidia_manifest,
+    get_nvidia_manifest_versions,
+)
+from cuda_redist_lib.utilities import mk_relative_path
+
+logger: Final[Logger] = get_logger(__name__)
+
+
+class PackageInfo(PydanticObject):
+    """
+    A package in the manifest, with a hash and a relative path.
+
+    The relative path is None when it can be reconstructed from information in the index.
+
+    A case where the relative path is non-None: TensorRT, which does not follow the usual naming convention.
+    """
+
+    sha256: Sha256
+    relative_path: None | Path = None
+
+
+PackageVariants: TypeAlias = PydanticMapping[None | CudaVariant, PackageInfo]
+
+Packages: TypeAlias = PydanticMapping[RedistPlatform, PackageVariants]
+
+
+class ReleaseInfo(PydanticObject):
+    """
+    Top-level values in the manifest from keys not prefixed with release_, augmented with the package_name.
+    """
+
+    license_path: None | Path = None
+    license: None | str = None
+    name: None | str = None
+    version: Version
+
+    @classmethod
+    def mk(cls: type[Self], nvidia_release: NvidiaReleaseV2 | NvidiaReleaseV3) -> Self:
+        """
+        Creates an instance of ReleaseInfo from the provided manifest dictionary, removing the fields
+        used to create the instance from the dictionary.
+        """
+        return cls.model_validate({
+            "license_path": nvidia_release.license_path,
+            "license": nvidia_release.license,
+            "name": nvidia_release.name,
+            "version": nvidia_release.version,
+        })
+
+
+class Release(PydanticObject):
+    release_info: ReleaseInfo
+    packages: Packages
+
+    @classmethod
+    def mk(
+        cls: type[Self],
+        package_name: PackageName,
+        nvidia_release: NvidiaReleaseV2 | NvidiaReleaseV3,
+    ) -> Self:
+        release_info = ReleaseInfo.mk(nvidia_release)
+
+        packages: dict[RedistPlatform, PackageVariants] = {
+            platform: mk_package_hashes(
+                package_name,
+                release_info,
+                platform,
+                package_or_cuda_variants_to_packages,
+            )
+            for platform, package_or_cuda_variants_to_packages in nvidia_release.packages().items()
+        }
+
+        return cls.model_validate({"release_info": release_info, "packages": packages})
+
+
+Manifest: TypeAlias = PydanticMapping[PackageName, Release]
+
+VersionedManifests: TypeAlias = PydanticMapping[Version, Manifest]
+
+Index: TypeAlias = PydanticMapping[RedistName, VersionedManifests]
+
+
+def mk_package_hashes(
+    package_name: PackageName,
+    release_info: ReleaseInfo,
+    platform: RedistPlatform,
+    package_or_cuda_variants_to_packages: NvidiaPackage | Mapping[CudaVariant, NvidiaPackage],
+) -> PackageVariants:
+    """
+    Creates an instance of PackageInfo from the provided manifest dictionary, removing the fields
+    used to create the instance from the dictionary.
+    NOTE: Because the keys may be prefixed with "cuda", indicating multiple packages, we return a sequence of
+    PackageInfo instances.
+    """
+    infos: dict[None | CudaVariant, PackageInfo] = {}
+    for cuda_variant_name, nvidia_package in (
+        {None: package_or_cuda_variants_to_packages}
+        if isinstance(package_or_cuda_variants_to_packages, NvidiaPackage)
+        else package_or_cuda_variants_to_packages
+    ).items():
+        sha256 = nvidia_package.sha256
+
+        # Verify that we can compute the correct relative path before throwing it away.
+        actual_relative_path = nvidia_package.relative_path
+        expected_relative_path = mk_relative_path(package_name, platform, release_info.version, cuda_variant_name)
+        package_info: PackageInfo
+        if actual_relative_path != expected_relative_path:
+            # TensorRT will fail this check because it doesn't follow the usual naming convention.
+            if release_info.name != "NVIDIA TensorRT":
+                logger.info(
+                    "Expected relative path to be %s, got %s",
+                    expected_relative_path,
+                    actual_relative_path,
+                )
+            package_info = PackageInfo.model_validate({
+                "sha256": sha256,
+                "relative_path": actual_relative_path,
+            })
+        else:
+            package_info = PackageInfo.model_validate({
+                "sha256": sha256,
+                "relative_path": None,
+            })
+
+        infos[cuda_variant_name] = package_info
+    return PackageVariants.model_validate(infos)
+
+
+def mk_manifest(
+    redist_name: RedistName,
+    version: Version,
+    nvidia_manifest: None | NvidiaManifest = None,
+    tensorrt_manifest_dir: None | Path = None,
+) -> Manifest:
+    if nvidia_manifest is None:
+        nvidia_manifest = get_nvidia_manifest(redist_name, version, tensorrt_manifest_dir)
+
+    releases: dict[str, Release] = {
+        package_name: release
+        for package_name, nvidia_release in nvidia_manifest.releases().items()
+        # Don't include releases for packages that have no packages for the platforms we care about.
+        if len((release := Release.mk(package_name, nvidia_release)).packages) != 0
+    }
+
+    return Manifest.model_validate(releases)
+
+
+def mk_index(tensorrt_manifest_dir: Path) -> Index:
+    return Index.model_validate({
+        redist_name: {
+            version: mk_manifest(redist_name, version, tensorrt_manifest_dir=tensorrt_manifest_dir)
+            for version in get_nvidia_manifest_versions(redist_name, tensorrt_manifest_dir)
+        }
+        for redist_name in RedistNames
+    })
diff --git a/pkgs/development/python-modules/cuda-redist-lib/cuda_redist_lib/logger.py b/pkgs/development/python-modules/cuda-redist-lib/cuda_redist_lib/logger.py
new file mode 100644
index 000000000000..28c70ad6124d
--- /dev/null
+++ b/pkgs/development/python-modules/cuda-redist-lib/cuda_redist_lib/logger.py
@@ -0,0 +1,26 @@
+import logging
+
+import rich.logging
+
+LOGGING_LEVEL = logging.INFO
+
+
+def get_logger(name: str) -> logging.Logger:
+    logger = logging.getLogger(name)
+    logger.setLevel(LOGGING_LEVEL)
+
+    handler = rich.logging.RichHandler(
+        console=rich.console.Console(
+            color_system=None,
+            emoji=False,
+            highlight=False,
+            markup=False,
+            stderr=True,
+        ),
+        rich_tracebacks=True,
+        show_time=False,
+    )
+    handler.setFormatter(logging.Formatter("%(message)s"))
+    logger.addHandler(handler)
+
+    return logger
diff --git a/pkgs/development/python-modules/cuda-redist-lib/cuda_redist_lib/manifest.py b/pkgs/development/python-modules/cuda-redist-lib/cuda_redist_lib/manifest.py
new file mode 100644
index 000000000000..b11a9052aec6
--- /dev/null
+++ b/pkgs/development/python-modules/cuda-redist-lib/cuda_redist_lib/manifest.py
@@ -0,0 +1,298 @@
+# NOTE: Open bugs in Pydantic like https://github.com/pydantic/pydantic/issues/8984 prevent the full switch to the type
+# keyword introduced in Python 3.12.
+import re
+from collections.abc import Mapping, Sequence
+from logging import Logger
+from pathlib import Path
+from typing import Annotated, Final, Self, override
+from urllib import request
+
+from pydantic import Field, field_validator, model_validator
+
+from cuda_redist_lib.extra_pydantic import ModelConfigAllowExtra, PydanticObject
+from cuda_redist_lib.extra_types import (
+    CudaVariant,
+    Date,
+    IgnoredRedistPlatforms,
+    MajorVersion,
+    Md5,
+    PackageName,
+    PackageNameTA,
+    RedistName,
+    RedistPlatform,
+    RedistPlatforms,
+    RedistUrlPrefix,
+    Sha256,
+    Version,
+    VersionTA,
+)
+from cuda_redist_lib.logger import get_logger
+
+logger: Final[Logger] = get_logger(__name__)
+
+
+class NvidiaPackage(PydanticObject):
+    relative_path: Annotated[Path, Field(description="Relative path to the package from the index URL.")]
+    sha256: Annotated[Sha256, Field(description="SHA256 hash of the package.")]
+    md5: Annotated[Md5, Field(description="MD5 hash of the package.")]
+    size: Annotated[
+        str,
+        Field(description="Size of the package in bytes, as a string.", pattern=r"\d+"),
+    ]
+
+
+class NvidiaReleaseCommon(PydanticObject):
+    name: Annotated[str, Field(description="Full name and description of the release.")]
+    license: Annotated[str, Field(description="License under which the release is distributed.")]
+    license_path: Annotated[
+        None | Path,
+        Field(description="Relative path to the license file.", default=None),
+    ]
+    version: Annotated[Version, Field(description="Version of the release.")]
+
+    def packages(
+        self,
+    ) -> Mapping[RedistPlatform, NvidiaPackage | Mapping[CudaVariant, NvidiaPackage]]:
+        raise NotImplementedError()
+
+
+def check_extra_keys_are_platforms[T: NvidiaReleaseCommon](self: T) -> T:
+    """
+    Ensure that all redistributable platforms are present as keys. Additionally removes ignored platforms from the
+    extra fields.
+
+    This is to avoid the scenario wherein the platforms are updated but this class is not.
+    """
+    if not self.__pydantic_extra__:
+        raise ValueError("No redistributable platforms found.")
+
+    # Remove ignored platforms
+    for platform in IgnoredRedistPlatforms & self.__pydantic_extra__.keys():
+        del self.__pydantic_extra__[platform]  # pyright: ignore[reportArgumentType]
+
+    # Check for keys which are not platforms
+    if unexpected_keys := self.__pydantic_extra__.keys() - RedistPlatforms:
+        unexpected_keys_str = ", ".join(sorted(unexpected_keys))
+        raise ValueError(f"Unexpected platform key(s) encountered: {unexpected_keys_str}")
+
+    return self
+
+
+# Does not have or use `cuda_variant` field
+# Does not have a `source` platform
+class NvidiaReleaseV2(NvidiaReleaseCommon):
+    model_config = ModelConfigAllowExtra
+    __pydantic_extra__: dict[  # pyright: ignore[reportIncompatibleVariableOverride]
+        RedistPlatform,  # NOTE: This is an invariant we must maintain
+        NvidiaPackage,
+    ]
+
+    @model_validator(mode="after")
+    def check_extra_keys_are_platforms(self) -> Self:
+        return check_extra_keys_are_platforms(self)
+
+    @override
+    def packages(self) -> Mapping[RedistPlatform, NvidiaPackage]:
+        return self.__pydantic_extra__
+
+
+# Has `cuda_variant` field
+class NvidiaReleaseV3(NvidiaReleaseCommon):
+    model_config = ModelConfigAllowExtra
+    __pydantic_extra__: dict[  # pyright: ignore[reportIncompatibleVariableOverride]
+        RedistPlatform,  # NOTE: This is an invariant we must maintain
+        NvidiaPackage | Mapping[CudaVariant, NvidiaPackage],  # NOTE: `source` does not use cuda variants
+    ]
+
+    cuda_variant: Annotated[
+        Sequence[MajorVersion],
+        Field(description="CUDA variants supported by the release."),
+    ]
+
+    @field_validator("cuda_variant", mode="after")
+    @classmethod
+    def validate_cuda_variant(cls, value: Sequence[MajorVersion]) -> Sequence[MajorVersion]:
+        if value == []:
+            raise ValueError("`cuda_variant` cannot be an empty list.")
+        return value
+
+    @model_validator(mode="after")
+    def check_extra_keys_are_platforms(self) -> Self:
+        return check_extra_keys_are_platforms(self)
+
+    @model_validator(mode="after")
+    def check_source_is_present(self) -> Self:
+        """
+        Ensure that the `source` platform is exclusive with all the others.
+        """
+        if "source" in self.__pydantic_extra__:
+            if len(self.__pydantic_extra__) > 1:
+                raise ValueError("The `source` platform is exclusive with all the others.")
+
+            if self.cuda_variant != []:
+                raise ValueError("The `source` platform requires `cuda_variant` be empty.")
+
+        return self
+
+    @model_validator(mode="after")
+    def check_extra_have_cuda_variant_keys(self) -> Self:
+        """
+        Ensure the values of the extra fields are objects keyed by CUDA variant.
+        """
+        allowed_cuda_variants = {f"cuda{major_version}" for major_version in self.cuda_variant}
+        for platform, variants in self.__pydantic_extra__.items():
+            if platform == "source" and not isinstance(variants, NvidiaPackage):
+                raise ValueError("The `source` platform must have a single package.")
+            elif not isinstance(variants, Mapping):
+                raise ValueError(f"Platform {platform} does not have a mapping of CUDA variants.")
+
+            # Check for keys which are not CUDA variants
+            if unexpected_keys := variants.keys() - allowed_cuda_variants:
+                unexpected_keys_str = ", ".join(sorted(unexpected_keys))
+                raise ValueError(
+                    f"Unexpected CUDA variant(s) encountered for platform {platform}: {unexpected_keys_str}"
+                )
+
+        return self
+
+    @override
+    def packages(
+        self,
+    ) -> Mapping[RedistPlatform, NvidiaPackage | Mapping[CudaVariant, NvidiaPackage]]:
+        return self.__pydantic_extra__
+
+
+# A manifest contains many release objects.
+class NvidiaManifest(PydanticObject):
+    model_config = ModelConfigAllowExtra
+    __pydantic_extra__: dict[  # pyright: ignore[reportIncompatibleVariableOverride]
+        PackageName,  # NOTE: This is an invariant we must maintain
+        NvidiaReleaseV3 | NvidiaReleaseV2,
+    ]
+
+    release_date: Annotated[Date, Field(description="Date of the manifest.")]
+    release_label: Annotated[None | Version, Field(description="Label of the manifest.", default=None)]
+    release_product: Annotated[
+        None | RedistName | str,  # NOTE: This should be RedistName, but cublasmp 0.1.0 release does not conform
+        Field(
+            description="Product name of the manifest.",
+            default=None,
+        ),
+    ]
+
+    @model_validator(mode="after")
+    def check_extra_keys_are_package_names(self) -> Self:
+        """
+        Ensure that all keys in `__pydantic_extra__` are package names.
+        """
+        if not self.__pydantic_extra__:
+            raise ValueError("No redistributable packages found.")
+
+        # Check for keys which are not package names
+        for potential_package_name in self.__pydantic_extra__.keys():
+            _ = PackageNameTA.validate_strings(potential_package_name)
+
+        return self
+
+    def releases(self) -> Mapping[PackageName, NvidiaReleaseV2 | NvidiaReleaseV3]:
+        return self.__pydantic_extra__
+
+
+# Returns true if the version should be ignored.
+def is_ignored_nvidia_manifest(redist_name: RedistName, version: Version) -> None | str:
+    match redist_name:
+        # These CUDA manifests are old enough that they don't conform to the same structure as the newer ones.
+        case "cuda" if version in {
+            "11.0.3",
+            "11.1.1",
+            "11.2.0",
+            "11.2.1",
+            "11.2.2",
+            "11.3.0",
+            "11.3.1",
+            "11.4.0",
+            "11.4.1",
+        }:
+            return "does not conform to the expected structure"
+        # The cuDNN manifests with four-component versions don't have a cuda_variant field.
+        # The three-component versions are fine.
+        case "cudnn" if len(version.split(".")) == 4:  # noqa: PLR2004
+            return "uses lib directory structure instead of cuda variant"
+        case _:
+            return None
+
+
+def get_nvidia_manifest_versions(
+    redist_name: RedistName, tensorrt_manifest_dir: None | Path = None
+) -> Sequence[Version]:
+    logger.info("Getting versions for %s", redist_name)
+    regex_pattern = re.compile(
+        r"""
+        redistrib_           # Match 'redistrib_'
+        (\d+(?:\.\d+){1,3})  # Capture a version number with 2-4 components
+        \.json               # Match '.json'
+        """,
+        flags=re.VERBOSE,
+    )
+
+    # Map major and minor component to the tuple of all components and the version string.
+    version_dict: dict[tuple[int, ...], tuple[tuple[int, ...], Version]] = {}
+
+    # For CUDA, and CUDA only, we take only the latest minor version for each major version.
+    # For other packages, like cuDNN, we take the latest patch version for each minor version.
+    # An example of why we do this: between patch releases of cuDNN, NVIDIA may not offer support for all
+    # architecutres! For instance, cuDNN 8.9.5 supports Jetson, but cuDNN 8.9.6 does not.
+    num_components: int
+    match redist_name:
+        case "cuda":
+            num_components = 2
+        case _:
+            num_components = 3
+
+    listing: str
+    match redist_name:
+        case "tensorrt":
+            if tensorrt_manifest_dir is None:
+                raise ValueError("Must provide the path to the tensorrt manifests")
+            listing = "\n".join(
+                redistrib_path.name for redistrib_path in tensorrt_manifest_dir.iterdir() if redistrib_path.is_file()
+            )
+        case _:
+            with request.urlopen(f"{RedistUrlPrefix}/{redist_name}/redist/index.html") as response:
+                listing = response.read().decode("utf-8")
+
+    for raw_version_match in regex_pattern.finditer(listing):
+        raw_version: str = raw_version_match.group(1)
+        version = VersionTA.validate_strings(raw_version)
+
+        reason = is_ignored_nvidia_manifest(redist_name, version)
+        if reason:
+            logger.info("Ignoring manifest %s version %s: %s", redist_name, version, reason)
+            continue
+
+        # Take only the latest minor version for each major version.
+        components = tuple(map(int, version.split(".")))
+        existing_components, _ = version_dict.get(components[:num_components], (None, None))
+        if existing_components is None or components > existing_components:
+            version_dict[components[:num_components]] = (components, version)
+
+    return [version for _, version in version_dict.values()]
+
+
+def get_nvidia_manifest_str(
+    redist_name: RedistName, version: Version, tensorrt_manifest_dir: None | Path = None
+) -> bytes:
+    logger.info("Getting manifest for %s %s", redist_name, version)
+    match redist_name:
+        case "tensorrt":
+            if tensorrt_manifest_dir is None:
+                raise ValueError("Must provide the path to the tensorrt manifests")
+            return (tensorrt_manifest_dir / f"redistrib_{version}.json").read_bytes()
+        case _:
+            return request.urlopen(f"{RedistUrlPrefix}/{redist_name}/redist/redistrib_{version}.json").read()
+
+
+def get_nvidia_manifest(
+    redist_name: RedistName, version: Version, tensorrt_manifest_dir: None | Path = None
+) -> NvidiaManifest:
+    return NvidiaManifest.model_validate_json(get_nvidia_manifest_str(redist_name, version, tensorrt_manifest_dir))
diff --git a/pkgs/development/python-modules/cuda-redist-lib/cuda_redist_lib/py.typed b/pkgs/development/python-modules/cuda-redist-lib/cuda_redist_lib/py.typed
new file mode 100644
index 000000000000..e69de29bb2d1
diff --git a/pkgs/development/python-modules/cuda-redist-lib/cuda_redist_lib/utilities.py b/pkgs/development/python-modules/cuda-redist-lib/cuda_redist_lib/utilities.py
new file mode 100644
index 000000000000..d318f367fe5d
--- /dev/null
+++ b/pkgs/development/python-modules/cuda-redist-lib/cuda_redist_lib/utilities.py
@@ -0,0 +1,45 @@
+# NOTE: Open bugs in Pydantic like https://github.com/pydantic/pydantic/issues/8984 prevent the full switch to the type
+# keyword introduced in Python 3.12.
+import base64
+from hashlib import sha256
+from pathlib import Path
+
+from cuda_redist_lib.extra_types import CudaVariant, PackageName, RedistPlatform, Sha256, SriHash, SriHashTA, Version
+
+
+def sha256_bytes_to_sri_hash(sha256_bytes: bytes) -> SriHash:
+    base64_hash = base64.b64encode(sha256_bytes).decode("utf-8")
+    sri_hash = f"sha256-{base64_hash}"
+    return SriHashTA.validate_strings(sri_hash)
+
+
+def sha256_to_sri_hash(sha256: Sha256) -> SriHash:
+    """
+    Convert a Base16 SHA-256 hash to a Subresource Integrity (SRI) hash.
+    """
+    return sha256_bytes_to_sri_hash(bytes.fromhex(sha256))
+
+
+def mk_sri_hash(bs: bytes) -> SriHash:
+    """
+    Compute a Subresource Integrity (SRI) hash from a byte string.
+    """
+    return sha256_bytes_to_sri_hash(sha256(bs).digest())
+
+
+def mk_relative_path(
+    package_name: PackageName,
+    platform: RedistPlatform,
+    version: Version,
+    cuda_variant: None | CudaVariant,
+) -> Path:
+    return (
+        Path(package_name)
+        / platform
+        / "-".join([
+            package_name,
+            platform,
+            (version + (f"_{cuda_variant}" if cuda_variant is not None else "")),
+            "archive.tar.xz",
+        ])
+    )
diff --git a/pkgs/development/python-modules/cuda-redist-lib/default.nix b/pkgs/development/python-modules/cuda-redist-lib/default.nix
new file mode 100644
index 000000000000..22900aae4c10
--- /dev/null
+++ b/pkgs/development/python-modules/cuda-redist-lib/default.nix
@@ -0,0 +1,76 @@
+{
+  annotated-types,
+  buildPythonPackage,
+  flit-core,
+  lib,
+  makeWrapper,
+  pydantic,
+  pyright,
+  pythonOlder,
+  rich,
+  ruff,
+}:
+let
+  inherit (lib.fileset) toSource unions;
+  inherit (lib.trivial) importTOML;
+  pyprojectAttrs = importTOML ./pyproject.toml;
+  finalAttrs = {
+    pname = pyprojectAttrs.project.name;
+    inherit (pyprojectAttrs.project) version;
+    pyproject = true;
+    disabled = pythonOlder "3.12";
+    src = toSource {
+      root = ./.;
+      fileset = unions [
+        ./pyproject.toml
+        ./cuda_redist_lib
+      ];
+    };
+    nativeBuildInputs = [ makeWrapper ];
+    build-system = [ flit-core ];
+    dependencies = [
+      annotated-types
+      pydantic
+      rich
+    ];
+    pythonImportsCheck = [ finalAttrs.pname ];
+    nativeCheckInputs = [
+      pyright
+      ruff
+    ];
+    passthru.optional-dependencies.dev = [
+      pyright
+      ruff
+    ];
+    doCheck = true;
+    checkPhase =
+      # preCheck
+      ''
+        runHook preCheck
+      ''
+      # Check with ruff
+      + ''
+        echo "Linting with ruff"
+        ruff check
+        echo "Checking format with ruff"
+        ruff format --diff
+      ''
+      # Check with pyright
+      + ''
+        echo "Typechecking with pyright"
+        pyright --warnings
+        echo "Verifying type completeness with pyright"
+        pyright --verifytypes ${finalAttrs.pname} --ignoreexternal
+      ''
+      # postCheck
+      + ''
+        runHook postCheck
+      '';
+    meta = with lib; {
+      description = pyprojectAttrs.project.description;
+      homepage = pyprojectAttrs.project.urls.Homepage;
+      maintainers = with maintainers; [ connorbaker ];
+    };
+  };
+in
+buildPythonPackage finalAttrs
diff --git a/pkgs/development/python-modules/cuda-redist-lib/pyproject.toml b/pkgs/development/python-modules/cuda-redist-lib/pyproject.toml
new file mode 100644
index 000000000000..c69fda5a025b
--- /dev/null
+++ b/pkgs/development/python-modules/cuda-redist-lib/pyproject.toml
@@ -0,0 +1,42 @@
+[build-system]
+requires = ["flit_core >=3.2,<4"]
+build-backend = "flit_core.buildapi"
+
+[project]
+name = "cuda_redist_lib"
+version = "0.1.0"
+authors = [{ name = "Connor Baker", email = "connorbaker@tweag.io" }]
+requires-python = ">=3.12"
+license = { text = "BSD-3-Clause" }
+description = "Library of functions for NVIDIA's redistributable manifests"
+dependencies = ["annotated-types", "pydantic", "rich"]
+
+[project.optional-dependencies]
+dev = ["ruff"]
+
+[project.scripts]
+regen-manifest-hashes = "cuda_redist_lib.cmd:regen_manifest_hashes.main"
+mk-index-of-sha256-and-relative-path = "cuda_redist_lib.cmd:mk_index_of_sha256_and_relative_path.main"
+
+[project.urls]
+Homepage = "https://github.com/NixOS/nixpkgs/tree/master/pkgs/development/python-modules/cuda-redist-lib"
+
+[tool.ruff]
+line-length = 120
+
+[tool.ruff.format]
+preview = true
+
+[tool.ruff.lint]
+preview = true
+select = ["F", "E", "W", "I", "PL", "FURB", "LOG", "RUF", "G", "TID"]
+ignore = [
+  # Ignore functions with many arguments (I like currying)
+  "PLR0913",
+]
+
+[tool.pyright]
+include = ["./cuda_redist_lib"]
+pythonVersion = "3.12"
+pythonPlatform = "Linux"
+typeCheckingMode = "strict"
diff --git a/pkgs/development/python-modules/cuda-redist-lib/tensorrt/README.md b/pkgs/development/python-modules/cuda-redist-lib/tensorrt/README.md
new file mode 100644
index 000000000000..5f282ec2c211
--- /dev/null
+++ b/pkgs/development/python-modules/cuda-redist-lib/tensorrt/README.md
@@ -0,0 +1,28 @@
+# tensorrt
+
+These redistributable manifests are made by hand to allow TensorRT to be packaged with the same functionality the other NVIDIA redistributable libraries are packaged with.
+
+Only available from 10.0.0 and onwards, which is when NVIDIA stopped putting them behind a login wall.
+
+You can find them at: <https://github.com/NVIDIA/TensorRT?tab=readme-ov-file#optional---if-not-using-tensorrt-container-specify-the-tensorrt-ga-release-build-path>.
+
+Construct entries using the provider `helper.sh` script.
+
+As an example:
+
+```console
+$ ./tensorrt/helper.sh 12.5 10.2.0.19 windows-x86_64
+main: storePath: /nix/store/l2hq83ihj3bcm4z836cz2dw3ilkhwrpy-TensorRT-10.2.0.19.Windows.win10.cuda-12.5.zip
+{
+  "windows-x86_64": {
+    "cuda12": {
+      "md5": "70282ec501c9e395a3ffdd0d2baf9d95",
+      "relative_path": "tensorrt/10.2.0/zip/TensorRT-10.2.0.19.Windows.win10.cuda-12.5.zip",
+      "sha256": "4a9c6e279fd36559551a6d88e37d835db5ebdc950246160257b0b538960e57fa",
+      "size": "1281366141"
+    }
+  }
+}
+```
+
+The `storePath` is useful for determining the date of the release.
diff --git a/pkgs/development/python-modules/cuda-redist-lib/tensorrt/helper.sh b/pkgs/development/python-modules/cuda-redist-lib/tensorrt/helper.sh
new file mode 100755
index 000000000000..67acea1bf3a4
--- /dev/null
+++ b/pkgs/development/python-modules/cuda-redist-lib/tensorrt/helper.sh
@@ -0,0 +1,127 @@
+#!/usr/bin/env bash
+
+# Requires nix and jq
+
+set -euo pipefail
+
+mkRelativePath() {
+  local -r cudaMajorMinorVersion=${1:?}
+  local -r tensorrtMajorMinorPatchBuildVersion=${2:?}
+  local -r redistArch=${3:?}
+
+  local -r tensorrtMajorMinorPatchVersion="$(echo "$tensorrtMajorMinorPatchBuildVersion" | cut -d. -f1-3)"
+  local -r tensorrtMinorVersion="$(echo "$tensorrtMajorMinorPatchVersion" | cut -d. -f2)"
+
+  local archiveDir=""
+  local archiveExtension=""
+  local osName=""
+  local platformName=""
+  case "$redistArch" in
+  linux-aarch64) archiveDir="tars" && archiveExtension="tar.gz" && osName="l4t" && platformName="aarch64-gnu" ;;
+  linux-sbsa)
+    archiveDir="tars" && archiveExtension="tar.gz" && platformName="aarch64-gnu"
+    # 10.0-10.3 use Ubuntu 22.40, 10.4+ use Ubuntu 24.04
+    case "$tensorrtMinorVersion" in
+    0|1|2|3) osName="Ubuntu-22.04" ;;
+    *) osName="Ubuntu-24.04" ;;
+    esac
+    ;;
+  linux-x86_64) archiveDir="tars" && archiveExtension="tar.gz" && osName="Linux" && platformName="x86_64-gnu" ;;
+  windows-x86_64)
+    archiveExtension="zip" && platformName="win10" 
+    # Windows info is different for 10.0.*
+    case "$tensorrtMinorVersion" in
+    0) archiveDir="zips" && osName="Windows10" ;;
+    *) archiveDir="zip" && osName="Windows" ;;
+    esac
+    ;;
+  *)
+    echo "mkRelativePath: Unsupported redistArch: $redistArch" >&2
+    exit 1
+    ;;
+  esac
+
+  local -r relativePath="tensorrt/$tensorrtMajorMinorPatchVersion/$archiveDir/TensorRT-${tensorrtMajorMinorPatchBuildVersion}.${osName}.${platformName}.cuda-${cudaMajorMinorVersion}.${archiveExtension}"
+  echo "$relativePath"
+}
+
+getNixStorePath() {
+  local -r relativePath=${1:?}
+  local -r jsonBlob="$(nix store prefetch-file --json "https://developer.nvidia.com/downloads/compute/machine-learning/$relativePath")"
+  if [[ -z $jsonBlob ]]; then
+    echo "getNixStorePath: Failed to fetch jsonBlob for relativePath: $relativePath" >&2
+    exit 1
+  fi
+  local -r storePath="$(echo "$jsonBlob" | jq -cr '.storePath')"
+  echo "$storePath"
+}
+
+printOutput() {
+  local -r cudaMajorMinorVersion=${1:?}
+  local -r redistArch=${2:?}
+  local -r md5Hash=${3:?}
+  local -r relativePath=${4:?}
+  local -r sha256Hash=${5:?}
+  local -r size=${6:?}
+
+  local -r cudaVariant="cuda$(echo "$cudaMajorMinorVersion" | cut -d. -f1)"
+
+  # Echo everything to stdout using JQ to format the output as JSON
+  jq \
+    --raw-output \
+    --sort-keys \
+    --null-input \
+    --arg redistArch "$redistArch" \
+    --arg cudaVariant "$cudaVariant" \
+    --arg md5Hash "$md5Hash" \
+    --arg relativePath "$relativePath" \
+    --arg sha256Hash "$sha256Hash" \
+    --arg size "$size" \
+    '{
+      $redistArch: {
+        $cudaVariant: {
+          md5: $md5Hash,
+          relative_path: $relativePath,
+          sha256: $sha256Hash,
+          size: $size
+        }
+      }
+    }'
+}
+
+main() {
+  local -r cudaMajorMinorVersion=${1:?}
+  if [[ ! $cudaMajorMinorVersion =~ ^[0-9]+\.[0-9]+$ ]]; then
+    echo "main: Invalid cudaMajorMinorVersion: $cudaMajorMinorVersion" >&2
+    exit 1
+  fi
+
+  local -r tensorrtMajorMinorPatchBuildVersion=${2:?}
+  if [[ ! $tensorrtMajorMinorPatchBuildVersion =~ ^[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
+    echo "main: Invalid tensorrtMajorMinorPatchBuildVersion: $tensorrtMajorMinorPatchBuildVersion" >&2
+    exit 1
+  fi
+
+  local -r redistArch=${3:?}
+  case "$redistArch" in
+  linux-aarch64) ;;
+  linux-sbsa) ;;
+  linux-x86_64) ;;
+  windows-x86_64) ;;
+  *)
+    echo "main: Unsupported redistArch: $redistArch" >&2
+    exit 1
+    ;;
+  esac
+
+  local -r relativePath="$(mkRelativePath "$cudaMajorMinorVersion" "$tensorrtMajorMinorPatchBuildVersion" "$redistArch")"
+  local -r storePath="$(getNixStorePath "$relativePath")"
+  echo "main: storePath: $storePath" >&2
+  local -r md5Hash="$(nix hash file --type md5 --base16 "$storePath")"
+  local -r sha256Hash="$(nix hash file --type sha256 --base16 "$storePath")"
+  local -r size="$(du -b "$storePath" | cut -f1)"
+
+  printOutput "$cudaMajorMinorVersion" "$redistArch" "$md5Hash" "$relativePath" "$sha256Hash" "$size"
+}
+
+main "$@"
diff --git a/pkgs/development/python-modules/cuda-redist-lib/tensorrt/redistrib_10.0.1.json b/pkgs/development/python-modules/cuda-redist-lib/tensorrt/redistrib_10.0.1.json
new file mode 100644
index 000000000000..20a111787ad5
--- /dev/null
+++ b/pkgs/development/python-modules/cuda-redist-lib/tensorrt/redistrib_10.0.1.json
@@ -0,0 +1,55 @@
+{
+  "release_date": "2024-04-15",
+  "release_label": "10.0.1",
+  "release_product": "tensorrt",
+  "tensorrt": {
+    "name": "NVIDIA TensorRT",
+    "license": "TensorRT",
+    "version": "10.0.1.6",
+    "cuda_variant": ["11", "12"],
+    "linux-aarch64": {
+      "cuda12": {
+        "md5": "34a63595d03ef613a8c5e152f32cb3a7",
+        "relative_path": "tensorrt/10.0.1/tars/TensorRT-10.0.1.6.l4t.aarch64-gnu.cuda-12.4.tar.gz",
+        "sha256": "27f0163f03e43ef4841143c6ed4e4c53381f111a62fd3d7f0bab5f9d92145e8b",
+        "size": "666711593"
+      }
+    },
+    "linux-sbsa": {
+      "cuda12": {
+        "md5": "17e6efd8e73c5aa519186afd17971cf4",
+        "relative_path": "tensorrt/10.0.1/tars/TensorRT-10.0.1.6.Ubuntu-22.04.aarch64-gnu.cuda-12.4.tar.gz",
+        "sha256": "9415d499f75aceed0057cf2b85cf6f92cfc9a3ebde89bf70309e31e2f95b9468",
+        "size": "2339317496"
+      }
+    },
+    "linux-x86_64": {
+      "cuda11": {
+        "md5": "8a8044a8b33911380fd27d06d16197e4",
+        "relative_path": "tensorrt/10.0.1/tars/TensorRT-10.0.1.6.Linux.x86_64-gnu.cuda-11.8.tar.gz",
+        "sha256": "5a42364ee9ac80a76f540da8b22358ab28ff456c60bd0428f9020fe0dc0f7e32",
+        "size": "2344859851"
+      },
+      "cuda12": {
+        "md5": "b19adfb78e3c1d630f2ae67967de9399",
+        "relative_path": "tensorrt/10.0.1/tars/TensorRT-10.0.1.6.Linux.x86_64-gnu.cuda-12.4.tar.gz",
+        "sha256": "a5cd2863793d69187ce4c73b2fffc1f470ff28cfd91e3640017e53b8916453d5",
+        "size": "2349001911"
+      }
+    },
+    "windows-x86_64": {
+      "cuda11": {
+        "md5": "9c5fc49bbc32ccafb3f2e8baf284668f",
+        "relative_path": "tensorrt/10.0.1/zips/TensorRT-10.0.1.6.Windows10.win10.cuda-11.8.zip",
+        "sha256": "1f6ab09315017d5d8aeb21c8dc33391c175d70b106262c456807f114bb40ef5b",
+        "size": "1243178280"
+      },
+      "cuda12": {
+        "md5": "997f478bcc86d42b82b4ea71ff1e26f4",
+        "relative_path": "tensorrt/10.0.1/zips/TensorRT-10.0.1.6.Windows10.win10.cuda-12.4.zip",
+        "sha256": "d667bd10b178e239b621a8929008ef3e27967d181bf07a39845a0f99edeec47a",
+        "size": "1256712427"
+      }
+    }
+  }
+}
diff --git a/pkgs/development/python-modules/cuda-redist-lib/tensorrt/redistrib_10.1.0.json b/pkgs/development/python-modules/cuda-redist-lib/tensorrt/redistrib_10.1.0.json
new file mode 100644
index 000000000000..60733fbd0ed9
--- /dev/null
+++ b/pkgs/development/python-modules/cuda-redist-lib/tensorrt/redistrib_10.1.0.json
@@ -0,0 +1,55 @@
+{
+  "release_date": "2024-05-29",
+  "release_label": "10.1.0",
+  "release_product": "tensorrt",
+  "tensorrt": {
+    "name": "NVIDIA TensorRT",
+    "license": "TensorRT",
+    "version": "10.1.0.27",
+    "cuda_variant": ["11", "12"],
+    "linux-aarch64": {
+      "cuda12": {
+        "md5": "1408cef1b8cc3b84dd1e9d70c3b84243",
+        "relative_path": "tensorrt/10.1.0/tars/TensorRT-10.1.0.27.l4t.aarch64-gnu.cuda-12.4.tar.gz",
+        "sha256": "508048d1ebf01f56265f0a15236c9570701ad5a59199a736ab43336a62be1be7",
+        "size": "665980780"
+      }
+    },
+    "linux-sbsa": {
+      "cuda12": {
+        "md5": "4bb9d517f83a5423c1baa619bcfd0e58",
+        "relative_path": "tensorrt/10.1.0/tars/TensorRT-10.1.0.27.Ubuntu-22.04.aarch64-gnu.cuda-12.4.tar.gz",
+        "sha256": "6c37f3852ac278401b873a3e5df7afea51c43c4c5616aa2415b008d6cd69ddb3",
+        "size": "2398575314"
+      }
+    },
+    "linux-x86_64": {
+      "cuda11": {
+        "md5": "449d5d601a898f23e94cc15a8b91d8ac",
+        "relative_path": "tensorrt/10.1.0/tars/TensorRT-10.1.0.27.Linux.x86_64-gnu.cuda-11.8.tar.gz",
+        "sha256": "b82256748ee82b1c11f392492c5a21bbb43c33d631daf0ead6580809861c3566",
+        "size": "2416878753"
+      },
+      "cuda12": {
+        "md5": "a9edcabc460f3a1411985668a21a5fa5",
+        "relative_path": "tensorrt/10.1.0/tars/TensorRT-10.1.0.27.Linux.x86_64-gnu.cuda-12.4.tar.gz",
+        "sha256": "606436ed219c72d1a25a889b2b0ae5cb5a68499dd6f944da4cabb3c34c067d55",
+        "size": "2415952766"
+      }
+    },
+    "windows-x86_64": {
+      "cuda11": {
+        "md5": "d04087d1a86095dc1cf85de52fbcab12",
+        "relative_path": "tensorrt/10.1.0/zip/TensorRT-10.1.0.27.Windows.win10.cuda-11.8.zip",
+        "sha256": "108a90329d137303d65192589e1ae0066d9a63bf393e861c7caf72cd38e6c717",
+        "size": "1270429150"
+      },
+      "cuda12": {
+        "md5": "5d370bb8d57e970745520b0c49f30f99",
+        "relative_path": "tensorrt/10.1.0/zip/TensorRT-10.1.0.27.Windows.win10.cuda-12.4.zip",
+        "sha256": "2eb98008944945377eb328871a308704e95bf3bb295fc548784c6da41a70bbed",
+        "size": "1269294617"
+      }
+    }
+  }
+}
diff --git a/pkgs/development/python-modules/cuda-redist-lib/tensorrt/redistrib_10.2.0.json b/pkgs/development/python-modules/cuda-redist-lib/tensorrt/redistrib_10.2.0.json
new file mode 100644
index 000000000000..54119063c0be
--- /dev/null
+++ b/pkgs/development/python-modules/cuda-redist-lib/tensorrt/redistrib_10.2.0.json
@@ -0,0 +1,47 @@
+{
+  "release_date": "2024-06-28",
+  "release_label": "10.2.0",
+  "release_product": "tensorrt",
+  "tensorrt": {
+    "name": "NVIDIA TensorRT",
+    "license": "TensorRT",
+    "version": "10.2.0.19",
+    "cuda_variant": ["11", "12"],
+    "linux-sbsa": {
+      "cuda12": {
+        "md5": "b25f83d0cc2a2984f120e94f7d7b9d49",
+        "relative_path": "tensorrt/10.2.0/tars/TensorRT-10.2.0.19.Ubuntu-22.04.aarch64-gnu.cuda-12.5.tar.gz",
+        "sha256": "be2e5c9427d5df818143c791b21514ab96087512deb2e8ed428e79d5cbf779dd",
+        "size": "2423326645"
+      }
+    },
+    "linux-x86_64": {
+      "cuda11": {
+        "md5": "6b592611baed8bf61e6d0cf3a5f0eeb8",
+        "relative_path": "tensorrt/10.2.0/tars/TensorRT-10.2.0.19.Linux.x86_64-gnu.cuda-11.8.tar.gz",
+        "sha256": "d8bc569e5801abf8d388820712afa13a9b6b3c75ce72c805cb4cac42eadf7c4d",
+        "size": "4331498525"
+      },
+      "cuda12": {
+        "md5": "b677e49afb760962c7e4e0120c589eba",
+        "relative_path": "tensorrt/10.2.0/tars/TensorRT-10.2.0.19.Linux.x86_64-gnu.cuda-12.5.tar.gz",
+        "sha256": "885ba84087d9633e07cdaf76b022a99c7460fbe42b487cabec6524409af2591b",
+        "size": "4341436891"
+      }
+    },
+    "windows-x86_64": {
+      "cuda11": {
+        "md5": "02fd3fa8a9a9aa6282d61c113ade3c98",
+        "relative_path": "tensorrt/10.2.0/zip/TensorRT-10.2.0.19.Windows.win10.cuda-11.8.zip",
+        "sha256": "846c83ea1bdef4c4f6b3c797d43b6545016dffb81cc0e1780c98465c8ecfec1c",
+        "size": "1278939362"
+      },
+      "cuda12": {
+        "md5": "70282ec501c9e395a3ffdd0d2baf9d95",
+        "relative_path": "tensorrt/10.2.0/zip/TensorRT-10.2.0.19.Windows.win10.cuda-12.5.zip",
+        "sha256": "4a9c6e279fd36559551a6d88e37d835db5ebdc950246160257b0b538960e57fa",
+        "size": "1281366141"
+      }
+    }
+  }
+}
diff --git a/pkgs/development/python-modules/cuda-redist-lib/tensorrt/redistrib_10.3.0.json b/pkgs/development/python-modules/cuda-redist-lib/tensorrt/redistrib_10.3.0.json
new file mode 100644
index 000000000000..7c963d78a277
--- /dev/null
+++ b/pkgs/development/python-modules/cuda-redist-lib/tensorrt/redistrib_10.3.0.json
@@ -0,0 +1,55 @@
+{
+  "release_date": "2024-08-05",
+  "release_label": "10.3.0",
+  "release_product": "tensorrt",
+  "tensorrt": {
+    "name": "NVIDIA TensorRT",
+    "license": "TensorRT",
+    "version": "10.3.0.26",
+    "cuda_variant": ["11", "12"],
+    "linux-aarch64": {
+      "cuda12": {
+        "md5": "af0f7c7782b173d0f9ac40e317fd1246",
+        "relative_path": "tensorrt/10.3.0/tars/TensorRT-10.3.0.26.l4t.aarch64-gnu.cuda-12.6.tar.gz",
+        "sha256": "35e7e7bf0a6b8e1a3429d9d2bcdbf6ce30d44683d5d78abab9fcc52bfbe9638a",
+        "size": "671329868"
+      }
+    },
+    "linux-sbsa": {
+      "cuda12": {
+        "md5": "2c0f9aff36e2f69734bd3be4bc338283",
+        "relative_path": "tensorrt/10.3.0/tars/TensorRT-10.3.0.26.Ubuntu-22.04.aarch64-gnu.cuda-12.5.tar.gz",
+        "sha256": "f0cd77ccab9137281e324aa95037355c5e5ce150cc102238dee016219b5dc713",
+        "size": "2443045156"
+      }
+    },
+    "linux-x86_64": {
+      "cuda11": {
+        "md5": "6b522fec426833d5e920384b64e9f0f8",
+        "relative_path": "tensorrt/10.3.0/tars/TensorRT-10.3.0.26.Linux.x86_64-gnu.cuda-11.8.tar.gz",
+        "sha256": "d4ef53c2550fd1e2ea4e8cccb39dc479f9a3ae289a1e3c5be00e0622e37d8ef7",
+        "size": "4371280787"
+      },
+      "cuda12": {
+        "md5": "78e2e5657f878c8e639775bcddc5ac92",
+        "relative_path": "tensorrt/10.3.0/tars/TensorRT-10.3.0.26.Linux.x86_64-gnu.cuda-12.5.tar.gz",
+        "sha256": "adff1cd5abe5d87013806172351e58fd024e5bf0fc61d49ef4b84cd38ed99081",
+        "size": "4381146404"
+      }
+    },
+    "windows-x86_64": {
+      "cuda11": {
+        "md5": "31fc8eb9ebcb150cafca3f1e4cef5933",
+        "relative_path": "tensorrt/10.3.0/zip/TensorRT-10.3.0.26.Windows.win10.cuda-11.8.zip",
+        "sha256": "f1e92c22750361cf77b78aebdc889294a4ba6801b14830523b9937edb6060f70",
+        "size": "1287931706"
+      },
+      "cuda12": {
+        "md5": "fd77ed55b40611b66e4313633aab76d3",
+        "relative_path": "tensorrt/10.3.0/zip/TensorRT-10.3.0.26.Windows.win10.cuda-12.5.zip",
+        "sha256": "2bb4bcb79e8c33575816d874b0512ea28c302af1c06ee6d224da71aa182f75e0",
+        "size": "1290368418"
+      }
+    }
+  }
+}
diff --git a/pkgs/development/python-modules/cuda-redist-lib/tensorrt/redistrib_10.4.0.json b/pkgs/development/python-modules/cuda-redist-lib/tensorrt/redistrib_10.4.0.json
new file mode 100644
index 000000000000..bdd13b600ee0
--- /dev/null
+++ b/pkgs/development/python-modules/cuda-redist-lib/tensorrt/redistrib_10.4.0.json
@@ -0,0 +1,55 @@
+{
+  "release_date": "2024-09-03",
+  "release_label": "10.4.0",
+  "release_product": "tensorrt",
+  "tensorrt": {
+    "name": "NVIDIA TensorRT",
+    "license": "TensorRT",
+    "version": "10.4.0.26",
+    "cuda_variant": ["11", "12"],
+    "linux-aarch64": {
+      "cuda12": {
+        "md5": "98b7b57ff79413c4f0811f7b46933fdf",
+        "relative_path": "tensorrt/10.4.0/tars/TensorRT-10.4.0.26.l4t.aarch64-gnu.cuda-12.6.tar.gz",
+        "sha256": "bf6a5bd6899d1ab2a5137a9a26c0cfc2472109a8e10fafef283871ea150dcd76",
+        "size": "646175572"
+      }
+    },
+    "linux-sbsa": {
+      "cuda12": {
+        "md5": "13a80badfcb9dfd6c47010224d7f9ff2",
+        "relative_path": "tensorrt/10.4.0/tars/TensorRT-10.4.0.26.Ubuntu-24.04.aarch64-gnu.cuda-12.6.tar.gz",
+        "sha256": "1fe1061a0a33522b12fbc8ba5cea35a49acff93b5cf11161e3f20cf8019f3951",
+        "size": "2492939497"
+      }
+    },
+    "linux-x86_64": {
+      "cuda11": {
+        "md5": "adccea05815528d6416b1236cd9a0133",
+        "relative_path": "tensorrt/10.4.0/tars/TensorRT-10.4.0.26.Linux.x86_64-gnu.cuda-11.8.tar.gz",
+        "sha256": "7cd001fcb10937a65201f253c2f3fece9eb0957f80977bf39a8952f4ef7ff0bb",
+        "size": "4375427076"
+      },
+      "cuda12": {
+        "md5": "f485ff3175144c4beaff6a699ea46e1b",
+        "relative_path": "tensorrt/10.4.0/tars/TensorRT-10.4.0.26.Linux.x86_64-gnu.cuda-12.6.tar.gz",
+        "sha256": "cb0273ecb3ba4db8993a408eedd354712301a6c7f20704c52cdf9f78aa97bbdb",
+        "size": "4475083948"
+      }
+    },
+    "windows-x86_64": {
+      "cuda11": {
+        "md5": "5be957f055c222791de684f0cf5b3cdc",
+        "relative_path": "tensorrt/10.4.0/zip/TensorRT-10.4.0.26.Windows.win10.cuda-11.8.zip",
+        "sha256": "a59cafbab4336253ae89cbb5255d7908ffd3673444ce998a1312ceaa771208cb",
+        "size": "1275205568"
+      },
+      "cuda12": {
+        "md5": "5607b4895c707349ac2c096ca1cab85e",
+        "relative_path": "tensorrt/10.4.0/zip/TensorRT-10.4.0.26.Windows.win10.cuda-12.6.zip",
+        "sha256": "3a7de83778b9e9f812fd8901e07e0d7d6fc54ce633fcff2e340f994df2c6356c",
+        "size": "1299970340"
+      }
+    }
+  }
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index df5d546d1964..46d01c343fb7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2704,6 +2704,8 @@ self: super: with self; {
 
   cu2qu = callPackage ../development/python-modules/cu2qu { };
 
+  cuda-redist-lib = callPackage ../development/python-modules/cuda-redist-lib { };
+
   customtkinter = callPackage ../development/python-modules/customtkinter { };
 
   cucumber-tag-expressions = callPackage ../development/python-modules/cucumber-tag-expressions { };
