From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/71] cuda-redist-feature-detector: init at 0.1.0
Date: Tue, 23 Apr 2024 03:54:15 +0000
Message-ID: <306172.patch.6324a9c4c599@nixpkgs.nixlore.dev>
In-Reply-To: <306172@nixpkgs.nixlore.dev>
References: <306172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306172/commits/6324a9c4c599b909626382ad299ec6d7f99418d1
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cuda-redist-feature-detector/.gitignore   |   2 +
 .../cu/cuda-redist-feature-detector/README.md |  30 ++++
 .../cuda_redist_feature_detector/__init__.py  |   0
 .../cuda_redist_feature_detector/__main__.py  |  71 ++++++++++
 .../cuda_versions_in_lib.py                   |  18 +++
 .../detectors/__init__.py                     |  25 ++++
 .../detectors/cuda_architectures.py           |  81 +++++++++++
 .../detectors/cuda_versions_in_lib.py         |  44 ++++++
 .../detectors/dir.py                          |  44 ++++++
 .../detectors/dynamic_library.py              |  36 +++++
 .../detectors/executable.py                   |  52 +++++++
 .../detectors/groupable_feature_detector.py   | 102 ++++++++++++++
 .../detectors/header.py                       |  40 ++++++
 .../detectors/needed_libs.py                  |  75 ++++++++++
 .../detectors/provided_libs.py                |  72 ++++++++++
 .../detectors/python_module.py                |  63 +++++++++
 .../detectors/static_library.py               |  36 +++++
 .../detectors/stubs.py                        |  45 ++++++
 .../detectors/types/__init__.py               |  18 +++
 .../detectors/utilities/__init__.py           |  13 ++
 .../detectors/utilities/_cached_path.py       | 101 ++++++++++++++
 .../cuda_redist_feature_detector/outputs.py   | 130 ++++++++++++++++++
 .../cuda_redist_feature_detector/py.typed     |   0
 .../cuda-redist-feature-detector/package.nix  |  76 ++++++++++
 .../pyproject.toml                            |  41 ++++++
 25 files changed, 1215 insertions(+)
 create mode 100644 pkgs/by-name/cu/cuda-redist-feature-detector/.gitignore
 create mode 100644 pkgs/by-name/cu/cuda-redist-feature-detector/README.md
 create mode 100644 pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/__init__.py
 create mode 100644 pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/__main__.py
 create mode 100644 pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/cuda_versions_in_lib.py
 create mode 100644 pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/__init__.py
 create mode 100644 pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/cuda_architectures.py
 create mode 100644 pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/cuda_versions_in_lib.py
 create mode 100644 pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/dir.py
 create mode 100644 pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/dynamic_library.py
 create mode 100644 pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/executable.py
 create mode 100644 pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/groupable_feature_detector.py
 create mode 100644 pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/header.py
 create mode 100644 pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/needed_libs.py
 create mode 100644 pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/provided_libs.py
 create mode 100644 pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/python_module.py
 create mode 100644 pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/static_library.py
 create mode 100644 pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/stubs.py
 create mode 100644 pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/types/__init__.py
 create mode 100644 pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/utilities/__init__.py
 create mode 100644 pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/utilities/_cached_path.py
 create mode 100644 pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/outputs.py
 create mode 100644 pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/py.typed
 create mode 100644 pkgs/by-name/cu/cuda-redist-feature-detector/package.nix
 create mode 100644 pkgs/by-name/cu/cuda-redist-feature-detector/pyproject.toml

diff --git a/pkgs/by-name/cu/cuda-redist-feature-detector/.gitignore b/pkgs/by-name/cu/cuda-redist-feature-detector/.gitignore
new file mode 100644
index 000000000000..95cbd0f0a2c9
--- /dev/null
+++ b/pkgs/by-name/cu/cuda-redist-feature-detector/.gitignore
@@ -0,0 +1,2 @@
+.ruff_cache
+__pycache__
\ No newline at end of file
diff --git a/pkgs/by-name/cu/cuda-redist-feature-detector/README.md b/pkgs/by-name/cu/cuda-redist-feature-detector/README.md
new file mode 100644
index 000000000000..8ee852bc6405
--- /dev/null
+++ b/pkgs/by-name/cu/cuda-redist-feature-detector/README.md
@@ -0,0 +1,30 @@
+# `cuda-redist-feature-detector`
+
+## Roadmap
+
+- \[ \] Improve dependency resolution by being less strict with versions.
+- \[ \] Further documentation.
+- \[ \] Test cases.
+
+## Overview
+
+This package provides a script which helps maintain the CUDA redistributable packages in Nixpkgs. It is meant to be used as part of the process of updating the manifests or supported CUDA versions in Nixpkgs. It is not meant to be used directly by users.
+
+### Implemented Feature Detectors
+
+These live in `cuda_redist_feature_detector/detectors`.
+
+- `cuda_architectures.py`: Runs `cuobjdump` on the unpacked archive to find the CUDA architectures it supports.
+- `cuda_versions_in_lib.py`: Checks for subdirectories in `lib` named after CUDA versions.
+- `dynamic_library.py`: Checks if the unpacked archive contains a `lib` directory with dynamic libraries.
+- `executable.py`: Checks if the unpacked archive contains executables in `bin`.
+- `header.py`: Checks if the unpacked archive contains a `include` directory with headers.
+- `needed_libs.py`: Runs `patchelf --print-needed` on the unpacked archive to find the libraries it needs.
+- `provided_libs.py`: Runs `patchelf --print-soname` on the unpacked archive to find the libraries it provides.
+- `python_module.py`: Checks if the unpacked archive contains a `site-packages` directory with Python modules.
+- `static_library.py`: Checks if the unpacked archive contains a `lib` directory with static libraries.
+- `stubs.py`: Checks if the unpacked archive contains a `stubs` or `lib/stubs` directory.
+
+## Usage
+
+TODO(@connorbaker)
diff --git a/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/__init__.py b/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/__init__.py
new file mode 100644
index 000000000000..e69de29bb2d1
diff --git a/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/__main__.py b/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/__main__.py
new file mode 100644
index 000000000000..8f68fa8c5837
--- /dev/null
+++ b/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/__main__.py
@@ -0,0 +1,71 @@
+import concurrent.futures
+import json
+import sys
+from argparse import ArgumentParser, Namespace
+from functools import partial
+from logging import Logger
+from pathlib import Path
+from typing import Any, Final
+
+from cuda_redist_lib.logger import get_logger
+from pydantic import BaseModel
+
+from cuda_redist_feature_detector.cuda_versions_in_lib import FeatureCudaVersionsInLib
+from cuda_redist_feature_detector.outputs import FeatureOutputs
+
+logger: Final[Logger] = get_logger(__name__)
+
+
+def setup_argparse() -> ArgumentParser:
+    parser: ArgumentParser = ArgumentParser()
+    mutex_group = parser.add_mutually_exclusive_group(required=True)
+    mutex_group.add_argument(
+        "--store-path", type=Path, help="Store path to provide to the feature detector. Outputs a feature blob."
+    )
+    mutex_group.add_argument(
+        "--stdin", action="store_true", help="Read store paths from stdin. Outputs a map from store path to features."
+    )
+    return parser
+
+
+def process_store_path(store_path: Path) -> dict[str, Any]:
+    outputs = FeatureOutputs.of(store_path)
+    cuda_versions_in_lib = FeatureCudaVersionsInLib.of(store_path)
+    dump_model = partial(BaseModel.model_dump, by_alias=True, exclude_none=True, exclude_unset=True, mode="json")
+    return {
+        "outputs": dump_model(outputs),
+        "cudaVersionsInLib": dump_model(cuda_versions_in_lib) if cuda_versions_in_lib else None,
+    }
+
+
+def main() -> None:
+    args: Namespace = setup_argparse().parse_args()
+    if args.store_path:
+        features = process_store_path(args.store_path)
+        print(json.dumps(features, indent=2, sort_keys=True))
+        return
+
+    # Case where we handle stdin
+    feature_map: dict[str, dict[str, Any]] = {}
+    with concurrent.futures.ProcessPoolExecutor() as executor:
+        # Get all of the manifests in parallel.
+        futures = {
+            executor.submit(process_store_path, Path(store_path)): store_path
+            for store_path in map(str.rstrip, sys.stdin)
+        }
+        num_tasks = len(futures)
+        logger.info("Processing %d store paths...", num_tasks)
+        for future in concurrent.futures.as_completed(futures):
+            store_path = futures[future]
+            try:
+                feature = future.result()
+                feature_map[store_path] = feature
+                logger.info("Processed %s", store_path)
+            except Exception as e:
+                raise RuntimeError(f"Error processing {store_path}: {e}")
+
+    print(json.dumps(feature_map, indent=2, sort_keys=True))
+
+
+if __name__ == "__main__":
+    main()
diff --git a/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/cuda_versions_in_lib.py b/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/cuda_versions_in_lib.py
new file mode 100644
index 000000000000..661dfcf5da01
--- /dev/null
+++ b/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/cuda_versions_in_lib.py
@@ -0,0 +1,18 @@
+from collections.abc import Sequence
+from pathlib import Path
+from typing import Self
+
+from cuda_redist_lib.extra_pydantic import PydanticSequence
+
+from cuda_redist_feature_detector.detectors import CudaVersionsInLibDetector
+
+
+class FeatureCudaVersionsInLib(PydanticSequence[str]):
+    """
+    A sequence of subdirectories of `lib` named after CUDA versions present in a CUDA redistributable package.
+    """
+
+    @classmethod
+    def of(cls, store_path: Path) -> Self:
+        paths: None | Sequence[Path] = CudaVersionsInLibDetector().find(store_path)
+        return cls([] if paths is None else [path.as_posix() for path in paths])
diff --git a/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/__init__.py b/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/__init__.py
new file mode 100644
index 000000000000..dad92897e6da
--- /dev/null
+++ b/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/__init__.py
@@ -0,0 +1,25 @@
+from .cuda_architectures import CudaArchitecturesDetector
+from .cuda_versions_in_lib import CudaVersionsInLibDetector
+from .dir import DirDetector
+from .dynamic_library import DynamicLibraryDetector
+from .executable import ExecutableDetector
+from .header import HeaderDetector
+from .needed_libs import NeededLibsDetector
+from .provided_libs import ProvidedLibsDetector
+from .python_module import PythonModuleDetector
+from .static_library import StaticLibraryDetector
+from .stubs import StubsDetector
+
+__all__ = [
+    "CudaArchitecturesDetector",
+    "CudaVersionsInLibDetector",
+    "DirDetector",
+    "DynamicLibraryDetector",
+    "ExecutableDetector",
+    "HeaderDetector",
+    "NeededLibsDetector",
+    "ProvidedLibsDetector",
+    "PythonModuleDetector",
+    "StaticLibraryDetector",
+    "StubsDetector",
+]
diff --git a/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/cuda_architectures.py b/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/cuda_architectures.py
new file mode 100644
index 000000000000..4e71a7d0eb4a
--- /dev/null
+++ b/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/cuda_architectures.py
@@ -0,0 +1,81 @@
+import re
+import subprocess
+import time
+from collections.abc import Mapping, Sequence, Set
+from dataclasses import dataclass, field
+from logging import Logger
+from pathlib import Path
+from typing import Final, override
+
+from cuda_redist_lib.extra_types import CudaArch, CudaArchTA
+from cuda_redist_lib.logger import get_logger
+
+from .groupable_feature_detector import GroupableFeatureDetector
+
+logger: Final[Logger] = get_logger(__name__)
+
+
+@dataclass
+class CudaArchitecturesDetector(GroupableFeatureDetector[CudaArch]):
+    """
+    Either:
+
+    - List of architectures supported by the given libraries.
+    - Mapping from subdirectory name to list of architectures supported by the libraries in that subdirectory.
+    """
+
+    dir: Path = Path("lib")
+    ignored_dirs: Set[Path] = field(default_factory=lambda: set(map(Path, ("stubs", "cmake", "Win32", "x64"))))
+
+    @staticmethod
+    @override
+    def path_feature_detector(path: Path) -> Set[CudaArch]:
+        """
+        Equivalent to the following bash snippet, sans ordering:
+
+        ```console
+        $ cuobjdump libcublas.so | grep 'arch =' | sort -u
+        arch = sm_35
+        ...
+        arch = sm_86
+        arch = sm_90
+        ```
+        """
+        logger.debug("Running cuobjdmp on %s...", path)
+        start_time = time.time()
+        result = subprocess.run(
+            ["cuobjdump", path],
+            capture_output=True,
+            check=False,
+        )
+        end_time = time.time()
+        logger.debug("Ran cuobjdump on %s in %d seconds.", path, end_time - start_time)
+
+        # Handle failure and the case where the library is GPU-agnostic.
+        if result.returncode != 0:
+            err_msg = result.stderr.decode("utf-8")
+            if "does not contain device code" in err_msg:
+                logger.debug("%s is GPU-agnostic.", path)
+                return set()
+
+            raise RuntimeError(f"Failed to run cuobjdump on {path}: {err_msg}")
+
+        output = result.stdout.decode("utf-8")
+        architecture_strs: set[str] = set(re.findall(r"^arch = (.+)$", output, re.MULTILINE))
+        architectures: set[CudaArch] = set(map(CudaArchTA.validate_python, architecture_strs))
+        logger.debug("Found architectures: %s", architectures)
+        return architectures
+
+    @staticmethod
+    @override
+    def path_filter(path: Path) -> bool:
+        return path.suffix == ".so"
+
+    @override
+    def find(self, store_path: Path) -> None | Sequence[CudaArch] | Mapping[str, Sequence[CudaArch]]:
+        logger.debug("Getting supported CUDA architectures for %s...", store_path)
+        start_time = time.time()
+        ret = super().find(store_path)
+        end_time = time.time()
+        logger.debug("Got supported CUDA architectures for %s in %d seconds.", store_path, end_time - start_time)
+        return ret
diff --git a/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/cuda_versions_in_lib.py b/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/cuda_versions_in_lib.py
new file mode 100644
index 000000000000..9b3d041a5032
--- /dev/null
+++ b/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/cuda_versions_in_lib.py
@@ -0,0 +1,44 @@
+import re
+from collections.abc import Sequence
+from dataclasses import dataclass
+from logging import Logger
+from pathlib import Path
+from typing import Final, override
+
+from cuda_redist_lib.logger import get_logger
+
+from .dir import DirDetector
+from .types import FeatureDetector
+
+logger: Final[Logger] = get_logger(__name__)
+
+
+@dataclass
+class CudaVersionsInLibDetector(FeatureDetector[Sequence[Path]]):
+    """
+    Detects the presence of non-empty directories under `lib` with the names of CUDA versions.
+    """
+
+    @override
+    def find(self, store_path: Path) -> None | Sequence[Path]:
+        """
+        Finds paths of non-empty directories under `lib` with the names of CUDA versions.
+        """
+        lib_dir = DirDetector(Path("lib")).find(store_path)
+        if lib_dir is None:
+            return None
+
+        cuda_version_pattern = re.compile(r"^\d+(?:\.\d+)?$")
+        lib_subdirs = sorted(
+            subdir.relative_to(lib_dir)
+            for path in lib_dir.iterdir()
+            if path.is_dir()
+            and (subdir := DirDetector(path).find(lib_dir)) is not None
+            and cuda_version_pattern.match(subdir.name)
+        )
+
+        if [] != lib_subdirs:
+            logger.debug("Found non-empty subdirectories under `lib`: %s.", lib_subdirs)
+            return lib_subdirs
+
+        return None
diff --git a/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/dir.py b/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/dir.py
new file mode 100644
index 000000000000..6591d4572f8c
--- /dev/null
+++ b/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/dir.py
@@ -0,0 +1,44 @@
+from dataclasses import dataclass
+from itertools import chain
+from logging import Logger
+from pathlib import Path
+from typing import Final, override
+
+from cuda_redist_lib.logger import get_logger
+
+from .types import FeatureDetector
+from .utilities import (
+    cached_path_exists,
+    cached_path_has_contents,
+    cached_path_is_dir,
+)
+
+logger: Final[Logger] = get_logger(__name__)
+
+
+@dataclass
+class DirDetector(FeatureDetector[Path]):
+    """
+    Detects the presence of non-empty directory.
+    """
+
+    dir: Path
+
+    @override
+    def find(self, store_path: Path) -> None | Path:
+        """
+        Finds the path to a non-empty directory within the given Nix store path.
+        """
+        dir_path = store_path / self.dir
+        satisfied = all(
+            all(test(parent) for test in (cached_path_exists, cached_path_has_contents, cached_path_is_dir))
+            # Get parents from root to path (reverse order), starting with the store path.
+            # This excludes the parents of the store path, like `/`, `/nix`, and `/nix/store`.
+            for parent in chain(dir_path.parents[::-1], (dir_path,))
+            if parent.is_relative_to(store_path)
+        )
+        if satisfied:
+            logger.debug("Found non-empty directory %s.", dir_path)
+        else:
+            logger.debug("Did not find non-empty directory %s.", dir_path)
+        return dir_path if satisfied else None
diff --git a/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/dynamic_library.py b/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/dynamic_library.py
new file mode 100644
index 000000000000..01a23aab68e4
--- /dev/null
+++ b/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/dynamic_library.py
@@ -0,0 +1,36 @@
+from collections.abc import Sequence
+from dataclasses import dataclass
+from logging import Logger
+from pathlib import Path
+from typing import Final, override
+
+from cuda_redist_lib.logger import get_logger
+
+from .dir import DirDetector
+from .types import FeatureDetector
+from .utilities import cached_path_rglob
+
+logger: Final[Logger] = get_logger(__name__)
+
+
+@dataclass
+class DynamicLibraryDetector(FeatureDetector[Sequence[Path]]):
+    """
+    Detects the presence of a dynamic library in the `lib` directory.
+    """
+
+    @override
+    def find(self, store_path: Path) -> None | Sequence[Path]:
+        """
+        Finds paths of dynamic libraries under `lib` within the given Nix store path.
+        """
+        lib_dir = DirDetector(Path("lib")).find(store_path)
+        if lib_dir is None:
+            return None
+
+        dynamic_libraries = cached_path_rglob(lib_dir, "*.so", files_only=True)
+        if [] != dynamic_libraries:
+            logger.debug("Found dynamic libraries: %s.", dynamic_libraries)
+            return dynamic_libraries
+
+        return None
diff --git a/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/executable.py b/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/executable.py
new file mode 100644
index 000000000000..e780d3513a74
--- /dev/null
+++ b/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/executable.py
@@ -0,0 +1,52 @@
+from collections.abc import Sequence
+from dataclasses import dataclass
+from logging import Logger
+from pathlib import Path
+from typing import Final, override
+
+from cuda_redist_lib.logger import get_logger
+
+from .dir import DirDetector
+from .types import FeatureDetector
+from .utilities import cached_path_rglob
+
+logger: Final[Logger] = get_logger(__name__)
+
+
+@dataclass
+class ExecutableDetector(FeatureDetector[Sequence[Path]]):
+    """
+    Detects the presence of an executable in the `bin` directory.
+    """
+
+    @staticmethod
+    def file_is_unix_executable(file: Path) -> bool:
+        return bool(file.stat().st_mode | 0o111)
+
+    @staticmethod
+    def file_is_windows_executable(file: Path) -> bool:
+        # Yes, I know DLLs are not executables, but they are okay to exist in the bin directory.
+        return file.suffix in {".bat", ".dll", ".exe"}
+
+    @override
+    def find(self, store_path: Path) -> None | Sequence[Path]:
+        """
+        Finds paths of executables under `bin` within the given Nix store path.
+        """
+        bin_dir = DirDetector(Path("bin")).find(store_path)
+        if bin_dir is None:
+            return None
+
+        executables = [
+            executable
+            for executable in cached_path_rglob(bin_dir, "*", files_only=True)
+            if any(
+                test(executable)
+                for test in (ExecutableDetector.file_is_unix_executable, ExecutableDetector.file_is_windows_executable)
+            )
+        ]
+        if [] != executables:
+            logger.debug("Found executables: %s.", executables)
+            return executables
+
+        return None
diff --git a/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/groupable_feature_detector.py b/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/groupable_feature_detector.py
new file mode 100644
index 000000000000..0cb602b6f4f2
--- /dev/null
+++ b/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/groupable_feature_detector.py
@@ -0,0 +1,102 @@
+from abc import abstractmethod
+from collections.abc import Iterable, Mapping, Sequence, Set
+from dataclasses import dataclass
+from functools import reduce
+from logging import Logger
+from pathlib import Path
+from typing import TYPE_CHECKING, Final, TypeVar, cast
+
+from cuda_redist_lib.logger import get_logger
+
+from .dir import DirDetector
+from .types import FeatureDetector
+from .utilities import cached_path_is_dir, cached_path_iterdir
+
+logger: Final[Logger] = get_logger(__name__)
+
+if TYPE_CHECKING:
+    from _typeshed import SupportsRichComparison
+
+    RichlyComparable = TypeVar("RichlyComparable", bound=SupportsRichComparison)
+else:
+    RichlyComparable = TypeVar("RichlyComparable")
+
+
+@dataclass
+class GroupableFeatureDetector(FeatureDetector[Sequence[RichlyComparable] | Mapping[str, Sequence[RichlyComparable]]]):
+    """
+    A detector that detects a feature or a group of features. Given a directory, ensures that there are subdirectories
+    if and only if there are no files directly under the directory. In the case there are no subdirectories, the
+    detector will return a list of features. In the case there are subdirectories, the detector will return a
+    dictionary mapping each subdirectory to a list of features.
+    """
+
+    dir: Path
+    ignored_dirs: Set[Path]
+
+    @staticmethod
+    @abstractmethod
+    def path_feature_detector(path: Path) -> Set[RichlyComparable]:
+        raise NotImplementedError
+
+    @staticmethod
+    @abstractmethod
+    def path_filter(path: Path) -> bool:
+        raise NotImplementedError
+
+    def paths_func(self, paths: Iterable[Path]) -> Sequence[RichlyComparable]:
+        """
+        Operates on a list of paths and accumulates the results of `self.path_feature_detector` on each path.
+
+        Applies `self.path_filter` to each path before passing it to `self.path_feature_detector`.
+
+        Returns a sorted, deduplicated list of features.
+        """
+        return sorted(
+            reduce(
+                set.union,  # type: ignore[arg-type]
+                map(self.path_feature_detector, filter(self.path_filter, paths)),
+                cast(set[RichlyComparable], set()),
+            )
+        )
+
+    def find(self, store_path: Path) -> None | Sequence[RichlyComparable] | Mapping[str, Sequence[RichlyComparable]]:
+        # Ensure that store_path is a directory which exists and is non-empty.
+        absolute_dir: None | Path = DirDetector(self.dir).find(store_path)
+        if absolute_dir is None:
+            return None
+
+        # Get rid of the ignored directories.
+        absolute_ignored_dirs = {absolute_dir / ignored_dir for ignored_dir in self.ignored_dirs}
+
+        items: list[Path] = []
+
+        for item in cached_path_iterdir(absolute_dir):
+            if cached_path_is_dir(item):
+                if item in absolute_ignored_dirs:
+                    logger.debug("Skipping ignored directory %s...", item)
+                else:
+                    logger.debug("Found subdirectory %s...", item)
+                    items.append(item)
+            elif not self.path_filter(item):
+                logger.debug("Skipping ignored file %s...", item)
+            else:
+                logger.debug("Found file %s...", item)
+                items.append(item)
+
+        # If there are no items, return None.
+        if [] == items:
+            return None
+
+        # If there are no subdirectories, return a list of features.
+        if all(item.is_file() for item in items):
+            return self.paths_func(items)
+
+        # If there are no files, return a dictionary mapping each subdirectory to a list of features.
+        if all(item.is_dir() for item in items):
+            return {
+                subdir.relative_to(absolute_dir).as_posix(): self.paths_func(cached_path_iterdir(subdir))
+                for subdir in items
+            }
+
+        raise RuntimeError(f"Found both subdirectories and items directly under {absolute_dir}: {items}.")
diff --git a/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/header.py b/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/header.py
new file mode 100644
index 000000000000..defc7c47b3ff
--- /dev/null
+++ b/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/header.py
@@ -0,0 +1,40 @@
+from collections.abc import Sequence
+from dataclasses import dataclass
+from logging import Logger
+from pathlib import Path
+from typing import Final, override
+
+from cuda_redist_lib.logger import get_logger
+
+from .dir import DirDetector
+from .types import FeatureDetector
+from .utilities import cached_path_rglob
+
+logger: Final[Logger] = get_logger(__name__)
+
+
+@dataclass
+class HeaderDetector(FeatureDetector[Sequence[Path]]):
+    """
+    Detects the presence of headers in the `include` directory.
+    """
+
+    @override
+    def find(self, store_path: Path) -> None | Sequence[Path]:
+        """
+        Finds paths of headers under `include` within the given Nix store path.
+        """
+        include_dir = DirDetector(Path("include")).find(store_path)
+        if include_dir is None:
+            return None
+
+        headers = [
+            header
+            for header in cached_path_rglob(include_dir, "*.*h*", files_only=True)
+            if header.suffix in {".h", ".hh", ".cuh", ".hpp", ".hxx"}
+        ]
+        if [] != headers:
+            logger.debug("Found headers: %s.", headers)
+            return headers
+
+        return None
diff --git a/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/needed_libs.py b/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/needed_libs.py
new file mode 100644
index 000000000000..1111447c6d4e
--- /dev/null
+++ b/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/needed_libs.py
@@ -0,0 +1,75 @@
+import subprocess
+import time
+from collections.abc import Mapping, Sequence, Set
+from dataclasses import dataclass, field
+from logging import Logger
+from pathlib import Path
+from typing import Final, override
+
+from cuda_redist_lib.extra_types import LibSoName, LibSoNameTA
+from cuda_redist_lib.logger import get_logger
+
+from .groupable_feature_detector import GroupableFeatureDetector
+
+logger: Final[Logger] = get_logger(__name__)
+
+
+@dataclass
+class NeededLibsDetector(GroupableFeatureDetector[LibSoName]):
+    """
+    Either:
+
+    - List of libs needed by the given libraries.
+    - Mapping from subdirectory name to list of libs needed by the libraries in that subdirectory.
+    """
+
+    dir: Path = Path("lib")
+    ignored_dirs: Set[Path] = field(default_factory=lambda: set(map(Path, ("stubs", "cmake", "Win32", "x64"))))
+
+    @staticmethod
+    @override
+    def path_feature_detector(path: Path) -> Set[LibSoName]:
+        """
+        Returns a values equivalent to the following bash snippet:
+
+        ```console
+        $ patchelf --print-needed ./libcusolver/lib/libcusolver.so
+        libdl.so.2
+        libcublas.so.11
+        libcublasLt.so.11
+        librt.so.1
+        libpthread.so.0
+        libm.so.6
+        libgcc_s.so.1
+        libc.so.6
+        ld-linux-x86-64.so.2
+        ```
+        """
+        logger.debug("Running patchelf --print-needed on %s...", path)
+        start_time = time.time()
+        result = subprocess.run(
+            ["patchelf", "--print-needed", path],
+            capture_output=True,
+            check=True,
+        )
+        end_time = time.time()
+        logger.debug("Ran patchelf --print-needed on %s in %s seconds.", path, end_time - start_time)
+        libs_needed: set[LibSoName] = {
+            LibSoNameTA.validate_python(name) for name in result.stdout.decode("utf-8").splitlines() if name
+        }
+        logger.debug("Libs needed: %s.", libs_needed)
+        return libs_needed
+
+    @staticmethod
+    @override
+    def path_filter(path: Path) -> bool:
+        return path.suffix == ".so"
+
+    @override
+    def find(self, store_path: Path) -> None | Sequence[LibSoName] | Mapping[str, Sequence[LibSoName]]:
+        logger.debug("Getting needed libs for %s...", store_path)
+        start_time = time.time()
+        ret = super().find(store_path)
+        end_time = time.time()
+        logger.debug("Got needed libs for %s in %s seconds.", store_path, end_time - start_time)
+        return ret
diff --git a/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/provided_libs.py b/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/provided_libs.py
new file mode 100644
index 000000000000..683bd5286801
--- /dev/null
+++ b/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/provided_libs.py
@@ -0,0 +1,72 @@
+import subprocess
+import time
+from collections.abc import Mapping, Sequence, Set
+from dataclasses import dataclass, field
+from logging import Logger
+from pathlib import Path
+from typing import Final, override
+
+from cuda_redist_lib.extra_types import LibSoName, LibSoNameTA
+from cuda_redist_lib.logger import get_logger
+
+from .groupable_feature_detector import GroupableFeatureDetector
+
+logger: Final[Logger] = get_logger(__name__)
+
+
+@dataclass
+class ProvidedLibsDetector(GroupableFeatureDetector[LibSoName]):
+    """
+    Either:
+
+    - List of libs provided by the given libraries.
+    - Mapping from subdirectory name to list of libs provided by the libraries in that subdirectory.
+    """
+
+    dir: Path = Path("lib")
+    ignored_dirs: Set[Path] = field(default_factory=lambda: set(map(Path, ("stubs", "cmake", "Win32", "x64"))))
+
+    @staticmethod
+    @override
+    def path_feature_detector(path: Path) -> Set[LibSoName]:
+        """
+        Returns the soname of the given library.
+
+        The value is equivalent to the following bash snippet:
+
+        ```console
+        $ patchelf --print-soname ./libcusolver/lib/libcusolver.so
+        libcusolver.so.11
+        ```
+        """
+        logger.debug("Running patchelf --print-soname on %s...", path)
+        start_time = time.time()
+        result = subprocess.run(
+            ["patchelf", "--print-soname", path],
+            capture_output=True,
+            check=True,
+        )
+        end_time = time.time()
+        logger.debug("Ran patchelf --print-soname on %s in %s seconds.", path, end_time - start_time)
+        name: str = result.stdout.decode("utf-8").strip()
+        if name:
+            lib_so_name: LibSoName = LibSoNameTA.validate_python(name)
+            logger.debug("Lib soname: %s.", lib_so_name)
+            return set((lib_so_name,))
+        else:
+            logger.info("No lib soname found for %s.", path)
+            return set()
+
+    @staticmethod
+    @override
+    def path_filter(path: Path) -> bool:
+        return path.suffix == ".so"
+
+    @override
+    def find(self, store_path: Path) -> None | Sequence[LibSoName] | Mapping[str, Sequence[LibSoName]]:
+        logger.debug("Getting needed libs for %s...", store_path)
+        start_time = time.time()
+        ret = super().find(store_path)
+        end_time = time.time()
+        logger.debug("Got needed libs for %s in %s seconds.", store_path, end_time - start_time)
+        return ret
diff --git a/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/python_module.py b/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/python_module.py
new file mode 100644
index 000000000000..73e5949faf88
--- /dev/null
+++ b/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/python_module.py
@@ -0,0 +1,63 @@
+from collections.abc import Sequence
+from dataclasses import dataclass
+from logging import Logger
+from pathlib import Path
+from typing import Final, override
+
+from cuda_redist_lib.logger import get_logger
+
+from .dir import DirDetector
+from .types import FeatureDetector
+from .utilities import cached_path_rglob
+
+logger: Final[Logger] = get_logger(__name__)
+
+
+@dataclass
+class PythonModuleDetector(FeatureDetector[Sequence[Path]]):
+    """
+    Detects the presence of python modules in the `site-packages` directory under `lib`.
+    """
+
+    @override
+    def find(self, store_path: Path) -> None | Sequence[Path]:
+        """
+        Finds paths of python modules under `site-packages` directory under `lib` within the given Nix store path.
+        """
+        lib_dir = DirDetector(Path("lib")).find(store_path)
+        if lib_dir is None:
+            return None
+
+        # Get the site-packages directory.
+        # There should only be one.
+        site_packages_dirs = [
+            subsubdir
+            for subdir in lib_dir.iterdir()
+            if subdir.is_dir() and subdir.name.startswith("python")
+            for subsubdir in subdir.iterdir()
+            if subsubdir.is_dir() and subsubdir.name == "site-packages"
+        ]
+
+        # If there are no lib subdirs, we can't have python modules.
+        if not site_packages_dirs:
+            logger.debug("No site-packages dir found.")
+            return None
+
+        # If there are multiple lib subdirs, we can't have python modules.
+        if len(site_packages_dirs) > 1:
+            raise RuntimeError(f"Found multiple site-packages dirs: {site_packages_dirs}")
+
+        # Get the python modules.
+        site_packages_dir = site_packages_dirs[0]
+
+        # Python modules must be non-empty.
+        if not any(site_packages_dir.iterdir()):
+            raise RuntimeError(f"Found empty site-packages dir: {site_packages_dir}")
+
+        # Get the python modules.
+        python_modules = cached_path_rglob(site_packages_dir, "*.py", files_only=True)
+        if [] != python_modules:
+            logger.debug("Found python modules: %s.", python_modules)
+            return python_modules
+
+        return None
diff --git a/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/static_library.py b/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/static_library.py
new file mode 100644
index 000000000000..9aa9e5aee438
--- /dev/null
+++ b/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/static_library.py
@@ -0,0 +1,36 @@
+from collections.abc import Sequence
+from dataclasses import dataclass
+from logging import Logger
+from pathlib import Path
+from typing import Final, override
+
+from cuda_redist_lib.logger import get_logger
+
+from .dir import DirDetector
+from .types import FeatureDetector
+from .utilities import cached_path_rglob
+
+logger: Final[Logger] = get_logger(__name__)
+
+
+@dataclass
+class StaticLibraryDetector(FeatureDetector[Sequence[Path]]):
+    """
+    Detects the presence of a static library in the `lib` directory.
+    """
+
+    @override
+    def find(self, store_path: Path) -> None | Sequence[Path]:
+        """
+        Finds paths of static libraries under `lib` within the given Nix store path.
+        """
+        lib_dir = DirDetector(Path("lib")).find(store_path)
+        if lib_dir is None:
+            return None
+
+        static_libraries = cached_path_rglob(lib_dir, "*.a", files_only=True)
+        if [] != static_libraries:
+            logger.debug("Found static libraries: %s.", static_libraries)
+            return static_libraries
+
+        return None
diff --git a/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/stubs.py b/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/stubs.py
new file mode 100644
index 000000000000..f6f30239ad85
--- /dev/null
+++ b/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/stubs.py
@@ -0,0 +1,45 @@
+from collections.abc import Sequence
+from dataclasses import dataclass
+from logging import Logger
+from pathlib import Path
+from typing import Final, override
+
+from cuda_redist_lib.logger import get_logger
+
+from .dir import DirDetector
+from .types import FeatureDetector
+from .utilities import cached_path_rglob
+
+logger: Final[Logger] = get_logger(__name__)
+
+
+@dataclass
+class StubsDetector(FeatureDetector[Sequence[Path]]):
+    """
+    Detects the presence of stubs libraries in the `lib` or `stubs` directories.
+    """
+
+    @override
+    def find(self, store_path: Path) -> None | Sequence[Path]:
+        """
+        Finds paths of stub libraries under `lib` or `stubs` within the given Nix store path.
+        """
+        lib_stubs_dir = DirDetector(Path("lib") / "stubs").find(store_path)
+        stubs_dir = DirDetector(Path("stubs")).find(store_path)
+        if lib_stubs_dir is None and stubs_dir is None:
+            return None
+
+        libraries: list[Path] = []
+        if lib_stubs_dir is not None:
+            libraries.extend(cached_path_rglob(lib_stubs_dir, "*.so", files_only=True))
+            libraries.extend(cached_path_rglob(lib_stubs_dir, "*.a", files_only=True))
+        if stubs_dir is not None:
+            libraries.extend(cached_path_rglob(stubs_dir, "*.so", files_only=True))
+            libraries.extend(cached_path_rglob(stubs_dir, "*.a", files_only=True))
+
+        libraries.sort()
+        if [] != libraries:
+            logger.debug("Found stubs libraries: %s.", libraries)
+            return libraries
+
+        return None
diff --git a/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/types/__init__.py b/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/types/__init__.py
new file mode 100644
index 000000000000..eeadd0ccd5dc
--- /dev/null
+++ b/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/types/__init__.py
@@ -0,0 +1,18 @@
+from abc import ABC, abstractmethod
+from pathlib import Path
+
+
+class FeatureDetector[T](ABC):
+    """
+    A generic feature detector which can detect the presence of a type `T` within a Nix store path.
+
+    1. Retrieves a list of paths of interest using `gather`.
+    2. Applies
+    """
+
+    @abstractmethod
+    def find(self, store_path: Path) -> None | T:
+        raise NotImplementedError
+
+    def detect(self, store_path: Path) -> bool:
+        return self.find(store_path) is not None
diff --git a/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/utilities/__init__.py b/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/utilities/__init__.py
new file mode 100644
index 000000000000..aeb332caa0b2
--- /dev/null
+++ b/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/utilities/__init__.py
@@ -0,0 +1,13 @@
+from ._cached_path import exists as cached_path_exists
+from ._cached_path import has_contents as cached_path_has_contents
+from ._cached_path import is_dir as cached_path_is_dir
+from ._cached_path import iterdir as cached_path_iterdir
+from ._cached_path import rglob as cached_path_rglob
+
+__all__ = [
+    "cached_path_exists",
+    "cached_path_has_contents",
+    "cached_path_is_dir",
+    "cached_path_iterdir",
+    "cached_path_rglob",
+]
diff --git a/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/utilities/_cached_path.py b/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/utilities/_cached_path.py
new file mode 100644
index 000000000000..71242e79eadf
--- /dev/null
+++ b/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/detectors/utilities/_cached_path.py
@@ -0,0 +1,101 @@
+from functools import lru_cache
+from logging import Logger
+from pathlib import Path
+from typing import Final
+
+from cuda_redist_lib.logger import get_logger
+
+logger: Final[Logger] = get_logger(__name__)
+
+
+def cache_hit_ratio(hits: int, misses: int, _maxsize: None | int, _currsize: int) -> float:
+    calls = hits + misses
+    return hits / calls if calls else 0.0
+
+
+@lru_cache
+def _exists(path: Path) -> bool:
+    """
+    Returns whether the given path exists.
+    """
+    return path.exists()
+
+
+@lru_cache
+def _is_dir(path: Path) -> bool:
+    """
+    Returns whether the given path is a directory.
+    """
+    return path.is_dir()
+
+
+@lru_cache
+def _iterdir(path: Path) -> list[Path]:
+    """
+    Returns the contents of the given path.
+    """
+    return sorted(path.iterdir())
+
+
+@lru_cache
+def _has_contents(path: Path) -> bool:
+    """
+    Returns whether the given path has contents.
+    """
+    return any(True for _ in path.iterdir())
+
+
+@lru_cache
+def _rglob(path: Path, pattern: str, files_only: bool = False) -> list[Path]:
+    """
+    Returns a list of paths matching the given patterns.
+    """
+    matched = path.rglob(pattern)
+    if files_only:
+        matched = (path for path in matched if path.is_file())
+    return sorted(matched)
+
+
+def exists(path: Path) -> bool:
+    """
+    Returns whether the given path exists.
+    """
+    path_exists = _exists(path)
+    logger.debug("Path %s %s exist.", path, "does" if path_exists else "does not")
+    return path_exists
+
+
+def is_dir(path: Path) -> bool:
+    """
+    Returns whether the given path is a directory.
+    """
+    path_is_dir = _is_dir(path)
+    logger.debug("Path %s %s a directory.", path, "is" if path_is_dir else "is not")
+    return path_is_dir
+
+
+def iterdir(path: Path) -> list[Path]:
+    """
+    Returns the contents of the given path.
+    """
+    path_iterdir = _iterdir(path)
+    logger.debug("Path %s has %s contents.", path, len(path_iterdir))
+    return path_iterdir
+
+
+def has_contents(path: Path) -> bool:
+    """
+    Returns whether the given path has contents.
+    """
+    path_has_contents = _has_contents(path)
+    logger.debug("Path %s %s contents.", path, "has" if path_has_contents else "does not have")
+    return path_has_contents
+
+
+def rglob(path: Path, pattern: str, files_only: bool = False) -> list[Path]:
+    """
+    Returns a list of paths matching the given patterns.
+    """
+    matched = _rglob(path, pattern, files_only)
+    logger.debug("Path %s has %s matches for pattern %s.", path, len(matched), pattern)
+    return matched
diff --git a/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/outputs.py b/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/outputs.py
new file mode 100644
index 000000000000..d5a32a85057a
--- /dev/null
+++ b/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/outputs.py
@@ -0,0 +1,130 @@
+from pathlib import Path
+from typing import Self
+
+from cuda_redist_lib.extra_pydantic import PydanticSequence
+
+from cuda_redist_feature_detector.detectors import (
+    DirDetector,
+    DynamicLibraryDetector,
+    ExecutableDetector,
+    StaticLibraryDetector,
+    StubsDetector,
+)
+
+
+class FeatureOutputs(PydanticSequence[str]):
+    """
+    Describes the different outputs a release can have.
+
+    A number of these checks are taken from
+    https://github.com/NixOS/nixpkgs/blob/d4d822f526f1f72a450da88bf35abe132181170f/pkgs/build-support/setup-hooks/multiple-outputs.sh.
+    """
+
+    @classmethod
+    def of(cls, store_path: Path) -> Self:
+        outputs: list[str] = ["out"]
+        for check, output in [
+            (cls.check_bin, "bin"),
+            (cls.check_dev, "dev"),
+            (cls.check_doc, "doc"),
+            (cls.check_include, "include"),
+            (cls.check_lib, "lib"),
+            (cls.check_python, "python"),
+            (cls.check_sample, "sample"),
+            (cls.check_static, "static"),
+            (cls.check_stubs, "stubs"),
+        ]:
+            if check(store_path):
+                outputs.append(output)
+        return cls(outputs)
+
+    @staticmethod
+    def check_bin(store_path: Path) -> bool:
+        """
+        A `bin` output requires that we have a non-empty `bin` directory containing at least one file with the
+        executable bit set.
+        """
+        return ExecutableDetector().detect(store_path)
+
+    @staticmethod
+    def check_dev(store_path: Path) -> bool:
+        """
+        A `dev` output requires that we have at least one of the following non-empty directories:
+
+        - `lib/pkgconfig`
+        - `share/pkgconfig`
+        - `lib/cmake`
+        - `share/aclocal`
+
+        NOTE: Absent from this list is `include`, which is handled by the `include` output. This is because the `dev`
+        output in Nixpkgs is used for development files and is selected as the default output to install if present.
+        Since we want to be able to access only the header files, they are present in a separate output.
+        """
+        return any(
+            DirDetector(dir).detect(store_path)
+            for dir in (
+                Path("include"),
+                Path("lib", "pkgconfig"),
+                Path("share", "pkgconfig"),
+                Path("lib", "cmake"),
+                Path("share", "aclocal"),
+            )
+        )
+
+    @staticmethod
+    def check_doc(store_path: Path) -> bool:
+        """
+        A `doc` output requires that we have at least one of the following non-empty directories:
+
+        - `share/info`
+        - `share/doc`
+        - `share/gtk-doc`
+        - `share/devhelp`
+        - `share/man`
+        """
+        return any(
+            DirDetector(Path("share") / dir).detect(store_path) for dir in ("info", "doc", "gtk-doc", "devhelp", "man")
+        )
+
+    @staticmethod
+    def check_include(store_path: Path) -> bool:
+        """
+        An `include` output requires that we have a non-empty `include` directory.
+        """
+        return DirDetector(Path("include")).detect(store_path)
+
+    @staticmethod
+    def check_lib(store_path: Path) -> bool:
+        """
+        A `lib` output requires that we have a non-empty lib directory containing at least one shared library.
+        """
+        return DynamicLibraryDetector().detect(store_path)
+
+    @staticmethod
+    def check_static(store_path: Path) -> bool:
+        """
+        A `static` output requires that we have a non-empty lib directory containing at least one static library.
+        """
+        return StaticLibraryDetector().detect(store_path)
+
+    @staticmethod
+    def check_stubs(store_path: Path) -> bool:
+        """
+        A `stubs` output requires that we have a non-empty `lib/stubs` or `stubs` directory containing at least one
+        shared or static library.
+        """
+        return StubsDetector().detect(store_path)
+
+    @staticmethod
+    def check_python(store_path: Path) -> bool:
+        """
+        A `python` output requires that we have a non-empty `python` directory.
+        """
+        return DirDetector(Path("python")).detect(store_path)
+
+    @staticmethod
+    def check_sample(store_path: Path) -> bool:
+        """
+        A `sample` output requires that we have a non-empty `samples` directory.
+        """
+        return DirDetector(Path("samples")).detect(store_path)
diff --git a/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/py.typed b/pkgs/by-name/cu/cuda-redist-feature-detector/cuda_redist_feature_detector/py.typed
new file mode 100644
index 000000000000..e69de29bb2d1
diff --git a/pkgs/by-name/cu/cuda-redist-feature-detector/package.nix b/pkgs/by-name/cu/cuda-redist-feature-detector/package.nix
new file mode 100644
index 000000000000..67ae9b321b16
--- /dev/null
+++ b/pkgs/by-name/cu/cuda-redist-feature-detector/package.nix
@@ -0,0 +1,76 @@
+{ lib, python312Packages }:
+let
+  inherit (lib.fileset) toSource unions;
+  inherit (lib.trivial) flip importTOML;
+  callPackage = flip python312Packages.callPackage { };
+  pyprojectAttrs = importTOML ./pyproject.toml;
+in
+callPackage (
+  {
+    annotated-types,
+    buildPythonPackage,
+    cuda-redist-lib,
+    flit-core,
+    lib,
+    pydantic,
+    pyright,
+    ruff,
+  }:
+  let
+    finalAttrs = {
+      pname = pyprojectAttrs.project.name;
+      inherit (pyprojectAttrs.project) version;
+      pyproject = true;
+      src = toSource {
+        root = ./.;
+        fileset = unions [
+          ./pyproject.toml
+          ./cuda_redist_feature_detector
+        ];
+      };
+      build-system = [ flit-core ];
+      dependencies = [
+        annotated-types
+        cuda-redist-lib
+        pydantic
+      ];
+      pythonImportsCheck = [ finalAttrs.pname ];
+      nativeCheckInputs = [
+        pyright
+        ruff
+      ];
+      passthru.optional-dependencies.dev = [
+        pyright
+        ruff
+      ];
+      doCheck = true;
+      checkPhase =
+        # preCheck
+        ''
+          runHook preCheck
+        ''
+        # Check with ruff
+        + ''
+          echo "Linting with ruff"
+          ruff check
+          echo "Checking format with ruff"
+          ruff format --diff
+        ''
+        # Check with pyright
+        + ''
+          echo "Typechecking with pyright"
+          pyright --warnings
+        ''
+        # postCheck
+        + ''
+          runHook postCheck
+        '';
+      meta = with lib; {
+        description = pyprojectAttrs.project.description;
+        homepage = pyprojectAttrs.project.urls.Homepage;
+        maintainers = with maintainers; [ connorbaker ];
+      };
+    };
+  in
+  buildPythonPackage finalAttrs
+)
diff --git a/pkgs/by-name/cu/cuda-redist-feature-detector/pyproject.toml b/pkgs/by-name/cu/cuda-redist-feature-detector/pyproject.toml
new file mode 100644
index 000000000000..46c93b6cca25
--- /dev/null
+++ b/pkgs/by-name/cu/cuda-redist-feature-detector/pyproject.toml
@@ -0,0 +1,41 @@
+[build-system]
+requires = ["flit_core >=3.2,<4"]
+build-backend = "flit_core.buildapi"
+
+[project]
+name = "cuda_redist_feature_detector"
+version = "0.1.0"
+authors = [{ name = "Connor Baker", email = "connorbaker@tweag.io" }]
+requires-python = ">=3.12"
+license = { text = "BSD-3-Clause" }
+description = "Library of functions for NVIDIA's redistributable manifests"
+dependencies = ["annotated-types", "cuda-redist-lib", "pydantic"]
+
+[project.optional-dependencies]
+dev = ["ruff"]
+
+[project.scripts]
+cuda-redist-feature-detector = "cuda_redist_feature_detector:__main__.main"
+
+[project.urls]
+Homepage = "https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name/cu/cuda-redist-feature-detector"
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
+include = ["./cuda_redist_feature_detector"]
+pythonVersion = "3.12"
+pythonPlatform = "Linux"
+typeCheckingMode = "strict"
