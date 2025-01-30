From: "Junji Hashimoto" <junji.hashimoto@gree.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-dawn: init at chromium/6988
Date: Thu, 30 Jan 2025 20:08:52 +0000
Message-ID: <378114.patch.c9e6e65a2139@nixpkgs.nixlore.dev>
In-Reply-To: <378114@nixpkgs.nixlore.dev>
References: <378114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378114/commits/c9e6e65a21397be64eea32755e8bea30d2a61382
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../google-dawn/generate_submodules_array.py  | 180 +++++++
 pkgs/by-name/go/google-dawn/package.nix       |  95 ++++
 pkgs/by-name/go/google-dawn/submodules.nix    | 164 ++++++
 .../go/google-dawn/test/CMakeLists.txt        |   4 +
 pkgs/by-name/go/google-dawn/test/default.nix  |  40 ++
 pkgs/by-name/go/google-dawn/test/test.cpp     | 502 ++++++++++++++++++
 6 files changed, 985 insertions(+)
 create mode 100755 pkgs/by-name/go/google-dawn/generate_submodules_array.py
 create mode 100644 pkgs/by-name/go/google-dawn/package.nix
 create mode 100644 pkgs/by-name/go/google-dawn/submodules.nix
 create mode 100644 pkgs/by-name/go/google-dawn/test/CMakeLists.txt
 create mode 100644 pkgs/by-name/go/google-dawn/test/default.nix
 create mode 100644 pkgs/by-name/go/google-dawn/test/test.cpp

diff --git a/pkgs/by-name/go/google-dawn/generate_submodules_array.py b/pkgs/by-name/go/google-dawn/generate_submodules_array.py
new file mode 100755
index 000000000000..a9e3379fb5f7
--- /dev/null
+++ b/pkgs/by-name/go/google-dawn/generate_submodules_array.py
@@ -0,0 +1,180 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -i python -p python310 nix-prefetch-git git
+"""
+generate_submodules_array.py
+
+Reads:
+  - DEPS file from Dawn
+  - tools/fetch_dawn_dependencies.py to get 'required_submodules'
+Parses submodules that are Git-based (url@commit), calls `nix-prefetch-git` to
+retrieve the sha256, then outputs Nix code:
+
+  submodules = [
+    {
+      path = "third_party/abseil-cpp";
+      src = {
+        url    = "...";
+        rev    = "...";
+        sha256 = "...";
+      };
+    }
+    ...
+  ];
+
+Usage:
+  python3 generate_submodules_array_with_sha.py \
+      --deps-file /path/to/dawn/DEPS \
+      --fetch-dawn-deps-file /path/to/dawn/tools/fetch_dawn_dependencies.py
+"""
+
+import argparse
+import ast
+import json
+import re
+import sys
+import subprocess
+from pathlib import Path
+
+def main():
+    parser = argparse.ArgumentParser(description='Generate a Nix array of submodules (with sha256) from Dawn DEPS.')
+    parser.add_argument('--deps-file', required=True,
+                        help='Path to the Dawn DEPS file')
+    parser.add_argument('--fetch-dawn-deps-file', required=True,
+                        help='Path to the Dawn tools/fetch_dawn_dependencies.py file')
+    args = parser.parse_args()
+
+    # 1) Read Dawn's DEPS file
+    with open(args.deps_file, 'r', encoding='utf-8') as f:
+        deps_code = f.read()
+
+    # We mock out 'Var(...)' calls so that the DEPS can be exec'd without failing.
+    class VarMock:
+        """Mock object for 'Var' calls inside DEPS."""
+        def __init__(self, name):
+            self.name = name
+        def __add__(self, other):
+            return f"{self.name}{other}"
+        def __radd__(self, other):
+            return f"{other}{self.name}"
+        def __str__(self):
+            return self.name
+
+    deps_globals = {}
+    deps_locals = {
+        'Var': VarMock,
+        'Str': str,
+        'True': True,
+        'False': False,
+        'None': None,
+    }
+    exec(deps_code, deps_globals, deps_locals)
+
+    # 2) Extract the 'deps' dict and 'vars' dict
+    if 'deps' not in deps_locals:
+        print("ERROR: The DEPS file does not define 'deps'.", file=sys.stderr)
+        sys.exit(1)
+    deps_dict = deps_locals['deps']
+
+    if 'vars' in deps_locals:
+        vars_dict = deps_locals['vars']
+    else:
+        vars_dict = {}
+
+    # 3) Read the tools/fetch_dawn_dependencies.py and locate required_submodules
+    with open(args.fetch_dawn_deps_file, 'r', encoding='utf-8') as f:
+        fetch_dawn_code = f.read()
+
+    pattern = re.compile(r'required_submodules\s*=\s*\[\s*(.*?)\]', re.DOTALL)
+    match = pattern.search(fetch_dawn_code)
+    if not match:
+        print("ERROR: Could not find `required_submodules` list in fetch_dawn_dependencies.py.")
+        sys.exit(1)
+
+    submodules_list_str = "[" + match.group(1) + "]"
+    try:
+        required_submodules = ast.literal_eval(submodules_list_str)
+    except Exception as e:
+        print(f"ERROR: Could not parse required_submodules.\n{e}", file=sys.stderr)
+        sys.exit(1)
+
+    # 4) For each required_submodule, if it has a "url" with '@commit' in DEPS, parse out url & rev
+    def expand_url(raw_url: str, variables: dict) -> str:
+        """Expand placeholders like {chromium_git} with 'variables' dict."""
+        return raw_url.format(**variables)
+
+    submodules_info = []
+
+    for submodule_path in required_submodules:
+        dep_info = deps_dict.get(submodule_path)
+        # Possibly none or CIPD. We only care if there's a "url" with an '@commit'.
+        if not dep_info or not isinstance(dep_info, dict):
+            continue
+        raw_url = dep_info.get('url', None)
+        if not raw_url:
+            continue
+
+        url_expanded = expand_url(raw_url, vars_dict)
+        if '@' not in url_expanded:
+            continue  # No pinned commit?
+
+        repo_url, rev = url_expanded.rsplit('@', 1)
+        submodules_info.append((submodule_path, repo_url, rev))
+
+    # 5) For each submodule, call nix-prefetch-git <url> <rev> to get the sha256
+    #    Then build up an array of dicts: { path, url, rev, sha256 }
+    results = []
+    for (path_str, url, rev) in submodules_info:
+        print(f"Fetching sha256 for {path_str} => {url}@{rev}", file=sys.stderr)
+        # e.g.:
+        #  nix-prefetch-git https://github.com/foo/bar.git <commit>
+        # returns JSON, parse the .sha256 field
+        try:
+            proc = subprocess.run(
+                ["nix-prefetch-git", url, rev],
+                check=True,
+                capture_output=True,
+                text=True
+            )
+            # parse JSON
+            data = json.loads(proc.stdout)
+            sha256 = data["hash"]
+        except Exception as e:
+            print(f"WARNING: Failed to prefetch submodule {path_str}:\n{e}", file=sys.stderr)
+            # Fallback to a dummy. We'll continue instead of exiting.
+            sha256 = "0000000000000000000000000000000000000000000000000000"
+
+        results.append({
+            "path": path_str,
+            "url": url,
+            "rev": rev,
+            "sha256": sha256
+        })
+
+    # 6) Print the submodules array in the requested format
+    #    submodules = [
+    #      {
+    #        path = "third_party/abseil-cpp";
+    #        src = fetchgit {
+    #          url = "...";
+    #          rev = "...";
+    #          sha256 = "...";
+    #        };
+    #      }
+    #      ...
+    #    ];
+    print('[')
+    for info in results:
+        print('  {')
+        print(f'    path = "{info["path"]}";')
+        print('    src = {')
+        print(f'      url    = "{info["url"]}";')
+        print(f'      rev    = "{info["rev"]}";')
+        print(f'      sha256 = "{info["sha256"]}";')
+        print(f'      fetchSubmodules = false;')
+        print('    };')
+        print('  }')
+    print(']')
+
+if __name__ == "__main__":
+    main()
+
diff --git a/pkgs/by-name/go/google-dawn/package.nix b/pkgs/by-name/go/google-dawn/package.nix
new file mode 100644
index 000000000000..c186a8d78d5f
--- /dev/null
+++ b/pkgs/by-name/go/google-dawn/package.nix
@@ -0,0 +1,95 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+  cmake,
+  pkg-config,
+  python3,
+  xorg,
+  apple-sdk_14,
+  callPackage,
+}:
+let
+  submods = import ./submodules.nix;
+  pyEnv = python3.withPackages (ps: [ ps.jinja2 ]);
+in
+stdenv.mkDerivation {
+  name = "google-dawn";
+  version = "chromium/6988";
+  src = fetchgit {
+    url = "https://dawn.googlesource.com/dawn";
+    rev = "9fdc31a111440f5e411a0082a7001763226aff51";
+    sha256 = "sha256-yBqV3PG5LQqK0NQ++h86HMlgQUFYMh+O4N1/rcOcYBg=";
+    fetchSubmodules = false;
+  };
+
+  buildInputs =
+    [
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      apple-sdk_14
+    ]
+    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+      xorg.libX11
+    ]
+    ++ (map (sm: fetchgit sm.src) submods);
+
+  nativeBuildInputs = [
+    cmake
+    pyEnv
+    pkg-config
+  ];
+  cmakeFlags = [
+    "-DBUILD_SHARED_LIBS=OFF"
+    "-DDAWN_BUILD_SAMPLES=OFF"
+    "-DDAWN_USE_GLFW=OFF"
+    "-DDAWN_BUILD_PROTOBUF=OFF"
+    "-DDAWN_FETCH_DEPENDENCIES=OFF"
+    "-DTINT_BUILD_CMD_TOOLS=OFF"
+    "-DTINT_BUILD_SAMPLES=OFF"
+    "-DTINT_BUILD_DOCS=OFF"
+    "-DTINT_BUILD_TESTS=OFF"
+    "-DDAWN_ENABLE_INSTALL=ON"
+    "-DDAWN_BUILD_MONOLITHIC_LIBRARY=ON"
+  ];
+
+  unpackPhase =
+    ''
+      runHook preUnpack
+      chmod +w $NIX_BUILD_TOP
+      cp -r $src/* $NIX_BUILD_TOP
+    ''
+    +
+      # Build a string for submodules
+      (
+        let
+          listOfSubmodules = builtins.concatStringsSep "\n" (
+            map (sm: ''
+              echo "Installing submodule: ${sm.path}"
+              mkdir -p "$NIX_BUILD_TOP/${sm.path}"
+              chmod 777 "$NIX_BUILD_TOP/${sm.path}"
+              cp -r ${fetchgit sm.src}/* "$NIX_BUILD_TOP/${sm.path}/"
+            '') submods
+          );
+        in
+        ''
+          echo "=== Installing submodules ==="
+          ${listOfSubmodules}
+        ''
+      )
+    + ''
+      # Empty ABSL_RANDOM_HWAES_X64_FLAGS for arm
+      chmod -R +w $NIX_BUILD_TOP
+      sed -i -e 's/-msse4.1//g' -e 's/-maes//g' $NIX_BUILD_TOP/third_party/abseil-cpp/absl/copts/GENERATED_AbseilCopts.cmake
+      runHook postUnpack
+    '';
+
+  passthru.tests.cmake = callPackage ./test { };
+
+  meta = {
+    description = "Library for implementing WebGPU in C++";
+    homepage = "https://dawn.googlesource.com/dawn";
+    license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.junjihashimoto ];
+  };
+}
diff --git a/pkgs/by-name/go/google-dawn/submodules.nix b/pkgs/by-name/go/google-dawn/submodules.nix
new file mode 100644
index 000000000000..679efb050d55
--- /dev/null
+++ b/pkgs/by-name/go/google-dawn/submodules.nix
@@ -0,0 +1,164 @@
+[
+  {
+    path = "third_party/abseil-cpp";
+    src = {
+      url = "https://chromium.googlesource.com/chromium/src/third_party/abseil-cpp";
+      rev = "f81f6c011baf9b0132a5594c034fe0060820711d";
+      sha256 = "sha256-zCtdwyYnXls4L/P2MAcBwwLjPEgpolii7nO8KVwXYUA=";
+      fetchSubmodules = false;
+    };
+  }
+  {
+    path = "third_party/dxc";
+    src = {
+      url = "https://chromium.googlesource.com/external/github.com/microsoft/DirectXShaderCompiler";
+      rev = "ef1472a14a0d8b85e5f0807d985f739eb47bb9e9";
+      sha256 = "sha256-CVp4vUME2gPJ2zI2ctaDl9fsSRvNoUcb6CX38xjtibQ=";
+      fetchSubmodules = false;
+    };
+  }
+  {
+    path = "third_party/dxheaders";
+    src = {
+      url = "https://chromium.googlesource.com/external/github.com/microsoft/DirectX-Headers";
+      rev = "980971e835876dc0cde415e8f9bc646e64667bf7";
+      sha256 = "sha256-0Miw1Cy/jmOo7bLFBOHuTRDV04cSeyvUEyPkpVsX9DA=";
+      fetchSubmodules = false;
+    };
+  }
+  {
+    path = "third_party/glfw";
+    src = {
+      url = "https://chromium.googlesource.com/external/github.com/glfw/glfw";
+      rev = "b35641f4a3c62aa86a0b3c983d163bc0fe36026d";
+      sha256 = "sha256-E1zXIDiw87badrLOZTvV+Wh9NZHu51nb70ZK9vlAlqE=";
+      fetchSubmodules = false;
+    };
+  }
+  {
+    path = "third_party/jinja2";
+    src = {
+      url = "https://chromium.googlesource.com/chromium/src/third_party/jinja2";
+      rev = "e2d024354e11cc6b041b0cff032d73f0c7e43a07";
+      sha256 = "sha256-eDJ/JmM/PI2bb0v5f3pPIlKuwQ7xiZkxlV0FTwS76Sc=";
+      fetchSubmodules = false;
+    };
+  }
+  {
+    path = "third_party/khronos/EGL-Registry";
+    src = {
+      url = "https://chromium.googlesource.com/external/github.com/KhronosGroup/EGL-Registry";
+      rev = "7dea2ed79187cd13f76183c4b9100159b9e3e071";
+      sha256 = "sha256-Z6DwLfgQ1wsJXz0KKJyVieOatnDmx3cs0qJ6IEgSq1A=";
+      fetchSubmodules = false;
+    };
+  }
+  {
+    path = "third_party/khronos/OpenGL-Registry";
+    src = {
+      url = "https://chromium.googlesource.com/external/github.com/KhronosGroup/OpenGL-Registry";
+      rev = "5bae8738b23d06968e7c3a41308568120943ae77";
+      sha256 = "sha256-K3PcRIiD3AmnbiSm5TwaLs4Gu9hxaN8Y91WMKK8pOXE=";
+      fetchSubmodules = false;
+    };
+  }
+  {
+    path = "third_party/libprotobuf-mutator/src";
+    src = {
+      url = "https://chromium.googlesource.com/external/github.com/google/libprotobuf-mutator.git";
+      rev = "a304ec48dcf15d942607032151f7e9ee504b5dcf";
+      sha256 = "sha256-ZyPweW+V5foxFQwjjMLkaRUo+FNV+kEDGIH/4oRV614=";
+      fetchSubmodules = false;
+    };
+  }
+  {
+    path = "third_party/protobuf";
+    src = {
+      url = "https://chromium.googlesource.com/chromium/src/third_party/protobuf";
+      rev = "da2fe725b80ac0ba646fbf77d0ce5b4ac236f823";
+      sha256 = "sha256-6F/283di/54VP3hKZA504o5Vl1I0NaWEijnuTWn4dJ4=";
+      fetchSubmodules = false;
+    };
+  }
+  {
+    path = "third_party/markupsafe";
+    src = {
+      url = "https://chromium.googlesource.com/chromium/src/third_party/markupsafe";
+      rev = "0bad08bb207bbfc1d6f3bbc82b9242b0c50e5794";
+      sha256 = "sha256-MUJdpLB4BF/z74UMMm1CC94nZnELJBkQ+ugP5cbDyfc=";
+      fetchSubmodules = false;
+    };
+  }
+  {
+    path = "third_party/glslang/src";
+    src = {
+      url = "https://chromium.googlesource.com/external/github.com/KhronosGroup/glslang";
+      rev = "633e9b6e15b7b142eb311ecc316858eab5425033";
+      sha256 = "sha256-B1W/bNAXLRL7qVOXm0Hl/8/5g6+irRz1XI9OhP6zUy0=";
+      fetchSubmodules = false;
+    };
+  }
+  {
+    path = "third_party/google_benchmark/src";
+    src = {
+      url = "https://chromium.googlesource.com/external/github.com/google/benchmark.git";
+      rev = "761305ec3b33abf30e08d50eb829e19a802581cc";
+      sha256 = "sha256-cH8s1gP6kCcojAAfTt5iQCVqiAaSooNk4BdaILujM3w=";
+      fetchSubmodules = false;
+    };
+  }
+  {
+    path = "third_party/googletest";
+    src = {
+      url = "https://chromium.googlesource.com/external/github.com/google/googletest";
+      rev = "7a7231c442484be389fdf01594310349ca0e42a8";
+      sha256 = "sha256-/1CgvcAiAtuEcRLTX283RwMzdS/JDUToCYe4T5z0v84=";
+      fetchSubmodules = false;
+    };
+  }
+  {
+    path = "third_party/spirv-headers/src";
+    src = {
+      url = "https://chromium.googlesource.com/external/github.com/KhronosGroup/SPIRV-Headers";
+      rev = "2b2e05e088841c63c0b6fd4c9fb380d8688738d3";
+      sha256 = "sha256-EZrWquud9CFrDNdskObCQQCR0HsXOZmJohh/0ybaT7g=";
+      fetchSubmodules = false;
+    };
+  }
+  {
+    path = "third_party/spirv-tools/src";
+    src = {
+      url = "https://chromium.googlesource.com/external/github.com/KhronosGroup/SPIRV-Tools";
+      rev = "bdf077623c55dabae66ce64639086b4391e14016";
+      sha256 = "sha256-dCZIu6Drg7vbrfFZc/OMdcHpLy/yblr9O32jDXyeVk4=";
+      fetchSubmodules = false;
+    };
+  }
+  {
+    path = "third_party/vulkan-headers/src";
+    src = {
+      url = "https://chromium.googlesource.com/external/github.com/KhronosGroup/Vulkan-Headers";
+      rev = "e43027aa41c4f51b12d79aeae53ff608951c36ec";
+      sha256 = "sha256-IIHahgvblcnaIhzQB73xfT810We3ROcZCDcvZKrCmzw=";
+      fetchSubmodules = false;
+    };
+  }
+  {
+    path = "third_party/vulkan-loader/src";
+    src = {
+      url = "https://chromium.googlesource.com/external/github.com/KhronosGroup/Vulkan-Loader";
+      rev = "a4680e67d0bad1dcc8a0fca2fc4b6f33519ae093";
+      sha256 = "sha256-dKo3XqNJzm9utSCpXFMy8X9IUlq2XoZDi7ycn0fV+iI=";
+      fetchSubmodules = false;
+    };
+  }
+  {
+    path = "third_party/vulkan-utility-libraries/src";
+    src = {
+      url = "https://chromium.googlesource.com/external/github.com/KhronosGroup/Vulkan-Utility-Libraries";
+      rev = "1ddbe6c40aeaf98d4138f07c325ebb01beeece68";
+      sha256 = "sha256-ZlUbz6pi0jEY2fKZQd+QlIKI8L9oQ8YrMc2R0SaV/Jo=";
+      fetchSubmodules = false;
+    };
+  }
+]
diff --git a/pkgs/by-name/go/google-dawn/test/CMakeLists.txt b/pkgs/by-name/go/google-dawn/test/CMakeLists.txt
new file mode 100644
index 000000000000..7eaa42c0d04f
--- /dev/null
+++ b/pkgs/by-name/go/google-dawn/test/CMakeLists.txt
@@ -0,0 +1,4 @@
+cmake_minimum_required(VERSION 3.0)
+set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS}")
+add_executable(test test.cpp)
+target_link_libraries(test "webgpu_dawn" "spdlog" "fmt")
diff --git a/pkgs/by-name/go/google-dawn/test/default.nix b/pkgs/by-name/go/google-dawn/test/default.nix
new file mode 100644
index 000000000000..d8d422ab9844
--- /dev/null
+++ b/pkgs/by-name/go/google-dawn/test/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  clangStdenv,
+  cmake,
+  google-dawn,
+  spdlog,
+  linkFarm,
+  symlinkJoin,
+}:
+clangStdenv.mkDerivation {
+  pname = "google-dawn-test";
+  version = google-dawn.version;
+
+  src = lib.fileset.toSource {
+    root = ./.;
+    fileset = lib.fileset.unions [
+      ./CMakeLists.txt
+      ./test.cpp
+    ];
+  };
+  cmakeFlags = [
+    "-DCMAKE_VERBOSE_MAKEFILE:BOOL=ON"
+  ];
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [
+    google-dawn
+    spdlog
+  ];
+
+  doCheck = true;
+
+  installPhase = ''
+    touch $out
+  '';
+
+  checkPhase = ''
+    ./test
+  '';
+}
diff --git a/pkgs/by-name/go/google-dawn/test/test.cpp b/pkgs/by-name/go/google-dawn/test/test.cpp
new file mode 100644
index 000000000000..9643e785f10a
--- /dev/null
+++ b/pkgs/by-name/go/google-dawn/test/test.cpp
@@ -0,0 +1,502 @@
+#include <array>
+#include <future>
+
+#include "webgpu/webgpu.h"
+#include "spdlog/spdlog.h"
+/*
+ * Approximate GELU kernel definition, implemented as a WGSL.
+ * In general GPU device code for WEBGPU is written in the WGSL domain specific
+ * language.
+ *
+ * Here inp and out correspond to bindings 0 and 1 respectively. In the main
+ * code, we create buffers for these bindings and populate them with data.
+ *
+ */
+const char *kShaderGELU = R"(
+const GELU_SCALING_FACTOR: f32 = 0.7978845608028654; // sqrt(2.0 / PI)
+@group(0) @binding(0) var<storage, read_write> inp: array<f32>;
+@group(0) @binding(1) var<storage, read_write> out: array<f32>;
+@compute @workgroup_size(256)
+fn main(
+    @builtin(global_invocation_id) GlobalInvocationID: vec3<u32>) {
+    let i: u32 = GlobalInvocationID.x;
+    // Ensure we do not access out of bounds
+    if (i < 3072) {
+        let x: f32 = inp[i];
+        let cube: f32 = 0.044715 * x * x * x;
+        out[i] = select(0.5 * x * (1.0 + tanh(GELU_SCALING_FACTOR
+                 * (x + .044715 * x * x * x))), x, x > 10.0);
+    }
+}
+)";
+
+/*
+ * Convenience function to check if a condition is true, if not log an error
+ * message and exit.
+ *
+ * @param condition: The condition to check.
+ * @param message: The error message to log if the condition is false.
+ * @param file: The file where the error occurred.
+ * @param line: The line where the error occurred.
+ */
+inline void check(bool condition, const char *message,
+                  const char *file = "unkown", int line = -1) {
+  if (!condition) {
+    spdlog::error("Error in file {} line {}:\n{}", file, line, message);
+    exit(1);
+  } else {
+    spdlog::trace("Success in file {} line {}:\n{}", file, line, message);
+  }
+}
+
+/*
+ * Convenience function to display the first few elements of an array. A more
+ * robust/extensive version of this is in array_utils.hpp this is minimal to keep
+ * this example self-contained.
+ *
+ * @param a: The array to show.
+ * @param name: The name of the array.
+ * @return: A string representation of the array.
+ */
+template <typename numtype, size_t N>
+std::string show(std::array<numtype, N> a, std::string name) {
+  std::string output = "\n\n";
+  if (name != "") {
+    output += name + " (" + std::to_string(N) + ") : \n";
+  }
+  for (size_t i = 0; i < N; i++) {
+    output += std::to_string(a[i]) + "\n";
+    if (i > 10) {
+      output += "...\n";
+      break;
+    }
+  }
+  return output;
+}
+
+int main() {
+
+  static constexpr size_t N = 3072;
+
+  // Host data - input and output arrays on the CPU
+  std::array<float, N> inputArr;
+  std::array<float, N> outputArr;
+  for (size_t i = 0; i < N; i++) {
+    // Populate input array with a range of dummy values
+    inputArr[i] = static_cast<float>(i) / 10.0;
+  }
+
+  // API representations for interfacing with the GPU
+  WGPUInstance instance; // The instance is the top-level context object for
+                         // WebGPU. It is used to create adapters.
+  WGPUAdapter adapter;   // The adapter is the physical device that WebGPU uses
+                         // to interface with the GPU.
+  WGPUDevice device;     // The device is the logical device that WebGPU uses to
+                         // interface with the adapter.
+  WGPUQueue queue;       // The queue is used to submit work to the GPU.
+
+  // Buffers - buffers are used to store data on the GPU.
+  WGPUBuffer inputBuffer;  // The input buffer is used to store the input data.
+  WGPUBuffer outputBuffer; // The output buffer is used to store the output data.
+  WGPUBuffer readbackBuffer; // The readback buffer is used to copy the output
+                             // data from the GPU back to the CPU.
+  WGPUCommandBuffer commandBuffer; // The command buffer is used to store the
+                                   // sequence of operations to be executed on
+                                   // the GPU.
+
+  // Async management - polling the GPU is asynchronous, so we need to manage
+  // the async work.
+  std::promise<void> promise; // used to signal when the work is done.
+  std::future<void> future;   // used to wait for the work to be done.
+
+  // Here we initialize the instance, adapter, device, and queue.
+  spdlog::info("Setting up GPU Context");
+  {
+    const WGPUInstanceDescriptor desc = {};
+    WGPURequestAdapterOptions adapterOpts = {};
+    WGPUDeviceDescriptor devDescriptor = {};
+    spdlog::info("Creating instance");
+    {
+      instance = wgpuCreateInstance(&desc);
+      check(instance, "Initialize WebGPU", __FILE__, __LINE__);
+    }
+    spdlog::info("Requesting adapter");
+    {
+      struct AdapterData {
+        WGPUAdapter adapter = nullptr;
+        bool requestEnded = false;
+      };
+      AdapterData adapterData;
+      WGPURequestAdapterCallbackInfo onAdapterRequestEnded = {
+        .nextInChain = NULL,
+        .mode        = WGPUCallbackMode_AllowSpontaneous,
+        .callback    = [](WGPURequestAdapterStatus status,
+                          WGPUAdapterImpl * adapter, WGPUStringView message,
+                          void *pUserData0,
+                          void *pUserData1
+                          ) {
+          AdapterData &adapterData = *reinterpret_cast<AdapterData *>(pUserData0);
+          check(status == WGPURequestAdapterStatus_Success,
+                "Request WebGPU adapter", __FILE__, __LINE__);
+          adapterData.adapter = adapter;
+          adapterData.requestEnded = true;
+        },
+        .userdata1   = (void*) &adapterData,
+        .userdata2   = NULL
+      };
+      wgpuInstanceRequestAdapter(instance, &adapterOpts, onAdapterRequestEnded);
+      assert(adapterData.requestEnded);
+      adapter = adapterData.adapter;
+      check(adapter, "Get WebGPU adapter", __FILE__, __LINE__);
+    }
+    spdlog::info("Requesting device");
+    {
+      struct DeviceData {
+        WGPUDevice device = nullptr;
+        bool requestEnded = false;
+      };
+      DeviceData devData;
+      WGPURequestDeviceCallbackInfo onDeviceRequestEnded = {
+        .nextInChain = NULL,
+        .mode        = WGPUCallbackMode_AllowSpontaneous,
+        .callback    = [](WGPURequestDeviceStatus status,
+                          WGPUDeviceImpl * device, WGPUStringView message,
+                          void *pUserData,
+                          void *pUserData2
+                          ) {
+          DeviceData &devData = *reinterpret_cast<DeviceData *>(pUserData);
+          check(status == WGPURequestDeviceStatus_Success,
+                "Could not get WebGPU device.", __FILE__, __LINE__);
+          spdlog::info("Device Request succeeded {}",
+                       static_cast<void *>(device));
+          devData.device = device;
+          devData.requestEnded = true;
+        },
+        .userdata1   = (void*) &devData,
+        .userdata2   = NULL
+      };
+      WGPUDeviceLostCallbackInfo callbackInfo = {
+        .nextInChain = NULL,
+        .mode        = WGPUCallbackMode_AllowSpontaneous,
+        .callback = [](WGPUDevice const * device, WGPUDeviceLostReason reason, struct WGPUStringView message, void* userdata1, void* userdata2) {
+          spdlog::error("Device lost:\n{}", message.data);
+        },
+        .userdata1 = NULL,
+        .userdata2 = NULL
+      };
+      WGPUUncapturedErrorCallbackInfo uncapturedErrorCallbackInfo = {
+        .nextInChain = NULL,
+        .callback = [](WGPUDevice const * device, WGPUErrorType type, struct WGPUStringView message, void* userdata1, void* userdata2) {
+          spdlog::error("Device uncaptured error: {}", message.data);
+        },
+        .userdata1 = NULL,
+        .userdata2 = NULL
+      };
+      devDescriptor.deviceLostCallbackInfo = callbackInfo;
+      devDescriptor.uncapturedErrorCallbackInfo = uncapturedErrorCallbackInfo;
+      wgpuAdapterRequestDevice(adapter, &devDescriptor, onDeviceRequestEnded);
+      assert(devData.requestEnded);
+      device = devData.device;
+      WGPULoggingCallbackInfo loggingCallbackInfo = {
+        .nextInChain = NULL,
+        .callback = [](WGPULoggingType type, struct WGPUStringView message, void* userdata1, void* userdata2) {
+            spdlog::info("WebGPU Validation: {}", message.data);
+        },
+        .userdata1 = NULL,
+        .userdata2 = NULL
+      };
+      wgpuDeviceSetLoggingCallback(
+          device,
+          loggingCallbackInfo);
+    }
+    // Queue
+    spdlog::info("Instantiating device queue");
+    queue = wgpuDeviceGetQueue(device);
+  }
+
+  // Here we setup the binding group layout. The binding group layout is used to
+  // define the layout of the bind group - e.g. how many buffers are going to be
+  // used and what their sizes are.
+  //
+  // The general pattern of using the WebGPU API is to populate a configuration
+  // using a descriptor type (*Descriptor), and then pass the descriptor to a
+  // factory function (*Create*) operation which returns a handle to the
+  // object. Sometimes the descriptors can be hierarchical and nested, but
+  // ultimately they are still just an elaborate set of configuration
+  // parameters.
+  //
+  // For example, here we populate a WGPUBindGroupLayoutDescriptor and then
+  // pass that to the wgpuDeviceCreateBindGroupLayout() function to get back a
+  // WGPUBindGroupLayout.
+  spdlog::info("Setting up binding group layout");
+  WGPUBindGroupLayout bgLayout;
+  static constexpr uint32_t bufferSize =
+      static_cast<uint32_t>(sizeof(float) * N);
+  spdlog::info("Buffer size: {}, number of elements {}", bufferSize, N);
+  {
+    WGPUBindGroupLayoutEntry bgLayoutEntries[2];
+    bgLayoutEntries[0] = (WGPUBindGroupLayoutEntry){
+        .binding = 0,
+        .visibility = WGPUShaderStage_Compute,
+        .buffer =
+            (WGPUBufferBindingLayout){
+                .type = WGPUBufferBindingType_Storage,
+                .minBindingSize = bufferSize,
+            },
+    };
+    bgLayoutEntries[1] = (WGPUBindGroupLayoutEntry){
+        .binding = 1,
+        .visibility = WGPUShaderStage_Compute,
+        .buffer =
+            (WGPUBufferBindingLayout){
+                .type = WGPUBufferBindingType_Storage,
+                .minBindingSize = bufferSize,
+            },
+    };
+    spdlog::info("Creating Binding Group Layout Description");
+    WGPUBindGroupLayoutDescriptor bgLayoutDesc = {
+        .entryCount = std::size(bgLayoutEntries),
+        .entries = bgLayoutEntries,
+    };
+    bgLayout = wgpuDeviceCreateBindGroupLayout(device, &bgLayoutDesc);
+  }
+
+  // After setting up the binding group layout we initialize the buffers by
+  // interacting with the device.
+  spdlog::info("Create buffers: input, output, and readback");
+  {
+    WGPUBufferDescriptor inputBufferDesc = {
+        .usage = WGPUBufferUsage_Storage | WGPUBufferUsage_CopyDst,
+        .size = bufferSize,
+    };
+    inputBuffer = wgpuDeviceCreateBuffer(device, &inputBufferDesc);
+    WGPUBufferDescriptor outputBufferDesc = {
+        .usage = WGPUBufferUsage_Storage | WGPUBufferUsage_CopyDst |
+                 WGPUBufferUsage_CopySrc,
+        .size = bufferSize,
+    };
+    outputBuffer = wgpuDeviceCreateBuffer(device, &outputBufferDesc);
+    WGPUBufferDescriptor readbackBufferDescriptor = {
+        .usage = WGPUBufferUsage_CopyDst | WGPUBufferUsage_MapRead,
+        .size = bufferSize,
+    };
+    readbackBuffer = wgpuDeviceCreateBuffer(device, &readbackBufferDescriptor);
+    check(inputBuffer, "Create input buffer", __FILE__, __LINE__);
+    check(outputBuffer, "Create output buffer", __FILE__, __LINE__);
+    check(readbackBuffer, "Create readback buffer", __FILE__, __LINE__);
+  }
+
+  // We create the bind group with references to the buffers and initialize the
+  // binding group. Does this seem redundant with the binding group layout?
+  // Probably.
+  // The bind group is used to bind the buffers to the compute pipeline.
+  // The bind group layout is used to define the layout of the bind group.
+  spdlog::info("Create the bind group");
+  WGPUBindGroup bindGroup;
+  {
+    WGPUBindGroupEntry bindGroupEntries[2];
+    bindGroupEntries[0] = (WGPUBindGroupEntry){
+        .binding = 0,
+        .buffer = inputBuffer,
+        .offset = 0,
+        .size = bufferSize,
+    };
+    bindGroupEntries[1] = (WGPUBindGroupEntry){
+        .binding = 1,
+        .buffer = outputBuffer,
+        .offset = 0,
+        .size = bufferSize,
+    };
+    WGPUBindGroupDescriptor bindGroupDesc = {
+        .layout = bgLayout,
+        .entryCount = std::size(bindGroupEntries),
+        .entries = bindGroupEntries,
+    };
+    bindGroup = wgpuDeviceCreateBindGroup(device, &bindGroupDesc);
+  }
+
+  // We create the compute pipeline with the shader module and pipeline layout.
+  // The compute pipeline is used to run the compute shader.
+  spdlog::info("Creating the compute pipeline");
+  WGPUComputePipeline computePipeline;
+  {
+    WGPUPipelineLayout pipelineLayout;
+    WGPUPipelineLayoutDescriptor pipelineLayoutDesc = {
+        .bindGroupLayoutCount = 1,
+        .bindGroupLayouts = &bgLayout,
+    };
+    pipelineLayout =
+        wgpuDeviceCreatePipelineLayout(device, &pipelineLayoutDesc);
+    WGPUShaderModuleWGSLDescriptor wgslDesc = {
+      .chain = {.sType = WGPUSType_ShaderSourceWGSL},
+      .code = {
+        .data = kShaderGELU,
+        .length = strlen(kShaderGELU)
+      }
+    };
+    WGPUShaderModuleDescriptor shaderModuleDesc = {
+      .nextInChain = &wgslDesc.chain,
+      .label = {
+        .data = "shader",
+        .length = strlen("shader")
+      }
+    };
+    WGPUComputePipelineDescriptor computePipelineDesc = {
+      .layout = pipelineLayout,
+      .compute = {
+        .module = wgpuDeviceCreateShaderModule(device, &shaderModuleDesc),
+        .entryPoint = {
+          .data = "main",
+          .length = strlen("main")
+        }
+      }
+    };
+    computePipeline =
+        wgpuDeviceCreateComputePipeline(device, &computePipelineDesc);
+    check(computePipeline, "Create compute pipeline", __FILE__, __LINE__);
+  }
+
+  // We create the command encoder and the compute pass encoder. The command
+  // encoder is used to encode commands for the GPU. The compute pass encoder is
+  // used to encode commands for the compute pipeline.
+  spdlog::info("Create the command encoder");
+  {
+    static constexpr uint32_t kWorkgroupSize = 256; // This needs to match the
+                                                    // workgroup size in the
+                                                    // shader.
+    WGPUCommandEncoder commandEncoder;
+    WGPUComputePassEncoder computePassEncoder;
+    commandEncoder = wgpuDeviceCreateCommandEncoder(device, nullptr);
+    computePassEncoder =
+        wgpuCommandEncoderBeginComputePass(commandEncoder, nullptr);
+    wgpuComputePassEncoderSetPipeline(computePassEncoder, computePipeline);
+    wgpuComputePassEncoderSetBindGroup(computePassEncoder, 0, bindGroup, 0,
+                                       nullptr);
+    wgpuComputePassEncoderDispatchWorkgroups(
+        computePassEncoder, (N + (kWorkgroupSize - 1)) / kWorkgroupSize, 1, 1);
+    wgpuComputePassEncoderEnd(computePassEncoder);
+    wgpuCommandEncoderCopyBufferToBuffer(commandEncoder, outputBuffer, 0,
+                                         readbackBuffer, 0, bufferSize);
+    commandBuffer = wgpuCommandEncoderFinish(commandEncoder, nullptr);
+    check(commandBuffer, "Create command buffer", __FILE__, __LINE__);
+  }
+  spdlog::info("Initializing promise and future");
+  promise = std::promise<void>();
+  future = promise.get_future();
+
+  spdlog::info("Copying input data to GPU");
+  wgpuQueueWriteBuffer(queue, inputBuffer, 0, inputArr.data(), bufferSize);
+
+  // Submit the command buffer and launch the kernel. The command buffer is
+  // submitted to the queue and a callback is set up to handle the completion of
+  // the job which updates the promise. A while loop is used to wait for the
+  // promise to be set.
+  spdlog::info("Submit the command buffer and launching the kernel");
+  struct CallbackData {
+    WGPUBuffer buffer;
+    size_t bufferSize;
+    float *output;
+    std::promise<void> *promise;
+  };
+  {
+
+    // Submit the command buffer
+    wgpuQueueSubmit(queue, 1, &commandBuffer);
+    CallbackData callbackData =
+        CallbackData{readbackBuffer, sizeof(outputArr), nullptr, &promise};
+    // Set up the callback for when the work is done
+    WGPUQueueWorkDoneCallbackInfo callback = {
+      .nextInChain = NULL,
+      .mode        = WGPUCallbackMode_AllowSpontaneous,
+      .callback    = [](WGPUQueueWorkDoneStatus status, void* userdata1, void* userdata2) {
+        spdlog::info("QueueOnSubmittedWorkDone status: {}",
+                     WGPUQueueWorkDoneStatus_Success == status);
+        check(status == WGPUQueueWorkDoneStatus_Success, "Queue work done",
+              __FILE__, __LINE__);
+        const auto *data = static_cast<CallbackData *>(userdata1);
+        data->promise->set_value();
+      },
+      .userdata1   = (void*) &callbackData,
+      .userdata2   = NULL
+    };
+    wgpuQueueOnSubmittedWorkDone(
+        queue,
+        callback);
+    // Wait for the promise to be set
+    while (future.wait_for(std::chrono::seconds(0)) !=
+           std::future_status::ready) {
+      wgpuInstanceProcessEvents(instance);
+    }
+  }
+
+  // Copy the output data back to the CPU. This requires its own command encoder
+  // and command buffer. As with the computation a job is asynchronously
+  // submitted to the queue and a callback is set up to handle the completion
+  // of the job which updates the promise.
+  //
+  // The execution blocks on the future until the promise is set, after which
+  // the result of the computation is copied to the outputArr array and is
+  // printed.
+  spdlog::info("Copying output to the CPU");
+  {
+    // reset the promise and future
+    promise = std::promise<void>();
+    future = promise.get_future();
+    spdlog::info("Setting up command encoder and command buffer for copying "
+                 "output to the CPU");
+    {
+      WGPUCommandEncoder commandEncoder;
+      WGPUComputePassEncoder computePassEncoder;
+      commandEncoder = wgpuDeviceCreateCommandEncoder(device, nullptr);
+      wgpuCommandEncoderCopyBufferToBuffer(commandEncoder, outputBuffer, 0,
+                                           readbackBuffer, 0, bufferSize);
+      commandBuffer = wgpuCommandEncoderFinish(commandEncoder, nullptr);
+      check(commandBuffer, "Create command buffer", __FILE__, __LINE__);
+    }
+    wgpuQueueSubmit(queue, 1, &commandBuffer);
+    CallbackData callbackData = {readbackBuffer, bufferSize, outputArr.data(),
+                                 &promise};
+    WGPUQueueWorkDoneCallbackInfo callback = {
+      .nextInChain = NULL,
+      .mode        = WGPUCallbackMode_AllowSpontaneous,
+      .callback    = [](WGPUQueueWorkDoneStatus status, void* userdata1, void* userdata2) {
+        spdlog::info("QueueOnSubmittedWorkDone status: {}",
+                     WGPUQueueWorkDoneStatus_Success == status);
+        check(status == WGPUQueueWorkDoneStatus_Success, "Queue work done",
+              __FILE__, __LINE__);
+        const auto *data = static_cast<CallbackData *>(userdata1);
+        WGPUBufferMapCallbackInfo callback = {
+          .nextInChain = NULL,
+          .mode        = WGPUCallbackMode_AllowSpontaneous,
+          .callback = [](WGPUMapAsyncStatus status, struct WGPUStringView message, void* userdata1, void* userdata2) {
+            const auto *data = static_cast<CallbackData *>(userdata1);
+            check(status == WGPUMapAsyncStatus_Success,
+                  "Map readbackBuffer", __FILE__, __LINE__);
+            const void *mappedData = wgpuBufferGetConstMappedRange(
+                                                                   data->buffer, /*offset=*/0, data->bufferSize);
+            check(mappedData, "Get mapped range", __FILE__, __LINE__);
+            memcpy(data->output, mappedData, data->bufferSize);
+            wgpuBufferUnmap(data->buffer);
+            data->promise->set_value();
+          },
+          .userdata1 = (void*) data,
+          .userdata2 = NULL
+        };
+        wgpuBufferMapAsync(data->buffer, WGPUMapMode_Read, 0, bufferSize, callback);
+      },
+      .userdata1   = (void*) &callbackData,
+      .userdata2   = NULL
+    };
+    wgpuQueueOnSubmittedWorkDone(
+        queue,
+        callback);
+    while (future.wait_for(std::chrono::seconds(0)) !=
+           std::future_status::ready) {
+      wgpuInstanceProcessEvents(instance);
+    }
+  }
+
+  spdlog::info("{}", show<float, N>(inputArr, "GELU Input"));
+  spdlog::info("{}", show<float, N>(outputArr, "GELU Output"));
+  spdlog::info("Done with GELU kernel");
+}
