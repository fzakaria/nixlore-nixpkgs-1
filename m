From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] or-tools: move to by-name
Date: Wed, 09 Apr 2025 15:57:36 +0000
Message-ID: <397405.patch.6c94a68c58c8@nixpkgs.nixlore.dev>
In-Reply-To: <397405@nixpkgs.nixlore.dev>
References: <397405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397405/commits/6c94a68c58c844bc90cf6b4a392fc0604933d7d8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...py-pybind11_abseil-status-extension-.patch |  41 +++++
 pkgs/by-name/or/or-tools/package.nix          | 160 ++++++++++++++++++
 ...py-pybind11_abseil-status-extension-.patch |  41 -----
 .../science/math/or-tools/default.nix         | 160 ------------------
 pkgs/top-level/all-packages.nix               |   2 +-
 5 files changed, 202 insertions(+), 202 deletions(-)
 create mode 100644 pkgs/by-name/or/or-tools/0001-Do-not-try-to-copy-pybind11_abseil-status-extension-.patch
 create mode 100644 pkgs/by-name/or/or-tools/package.nix
 delete mode 100644 pkgs/development/libraries/science/math/or-tools/0001-Do-not-try-to-copy-pybind11_abseil-status-extension-.patch
 delete mode 100644 pkgs/development/libraries/science/math/or-tools/default.nix

diff --git a/pkgs/by-name/or/or-tools/0001-Do-not-try-to-copy-pybind11_abseil-status-extension-.patch b/pkgs/by-name/or/or-tools/0001-Do-not-try-to-copy-pybind11_abseil-status-extension-.patch
new file mode 100644
index 000000000000..b3529481eb8e
--- /dev/null
+++ b/pkgs/by-name/or/or-tools/0001-Do-not-try-to-copy-pybind11_abseil-status-extension-.patch
@@ -0,0 +1,41 @@
+--- a/cmake/python.cmake
++++ b/cmake/python.cmake
+@@ -322,7 +322,6 @@
+ file(GENERATE OUTPUT ${PYTHON_PROJECT_DIR}/linear_solver/__init__.py CONTENT "")
+ file(GENERATE OUTPUT ${PYTHON_PROJECT_DIR}/linear_solver/python/__init__.py CONTENT "")
+ if(BUILD_MATH_OPT)
+-  file(GENERATE OUTPUT ${PYTHON_PROJECT_DIR}/../pybind11_abseil/__init__.py CONTENT "")
+   file(GENERATE OUTPUT ${PYTHON_PROJECT_DIR}/math_opt/__init__.py CONTENT "")
+   file(GENERATE OUTPUT ${PYTHON_PROJECT_DIR}/math_opt/core/__init__.py CONTENT "")
+   file(GENERATE OUTPUT ${PYTHON_PROJECT_DIR}/math_opt/core/python/__init__.py CONTENT "")
+@@ -635,9 +634,6 @@
+   COMMAND ${CMAKE_COMMAND} -E
+    $<IF:$<BOOL:${BUILD_MATH_OPT}>,copy,true>
+    $<TARGET_FILE:math_opt_pybind11> ${PYTHON_PROJECT}/math_opt/core/python
+-  COMMAND ${CMAKE_COMMAND} -E
+-   $<IF:$<BOOL:${BUILD_MATH_OPT}>,copy,true>
+-   $<TARGET_FILE:status_py_extension_stub> ${PYTHON_PROJECT}/../pybind11_abseil
+   COMMAND ${CMAKE_COMMAND} -E
+    $<IF:$<TARGET_EXISTS:pdlp_pybind11>,copy,true>
+    $<$<TARGET_EXISTS:pdlp_pybind11>:$<TARGET_FILE:pdlp_pybind11>> ${PYTHON_PROJECT}/pdlp/python
+@@ -696,7 +692,6 @@
+   COMMAND ${stubgen_EXECUTABLE} -p ortools.constraint_solver.pywrapcp --output .
+   COMMAND ${stubgen_EXECUTABLE} -p ortools.linear_solver.pywraplp --output .
+   COMMAND ${stubgen_EXECUTABLE} -p ortools.linear_solver.python.model_builder_helper --output .
+-  COMMAND ${stubgen_EXECUTABLE} -p pybind11_abseil.status --output .
+   COMMAND ${stubgen_EXECUTABLE} -p ortools.math_opt.core.python.solver --output .
+   COMMAND ${stubgen_EXECUTABLE} -p ortools.pdlp.python.pdlp --output .
+   COMMAND ${stubgen_EXECUTABLE} -p ortools.sat.python.cp_model_helper --output .
+--- a/ortools/python/setup.py.in
++++ b/ortools/python/setup.py.in
+@@ -83,10 +83,6 @@
+             '*.pyi',
+             'py.typed'
+         ],
+-        'pybind11_abseil':[
+-            '$<TARGET_FILE_NAME:status_py_extension_stub>',
+-            '*.pyi'
+-        ],
+         '@PYTHON_PROJECT@.math_opt':['*.pyi'],
+         '@PYTHON_PROJECT@.math_opt.core.python':[
+             '$<TARGET_FILE_NAME:math_opt_pybind11>',
diff --git a/pkgs/by-name/or/or-tools/package.nix b/pkgs/by-name/or/or-tools/package.nix
new file mode 100644
index 000000000000..4457003bbadf
--- /dev/null
+++ b/pkgs/by-name/or/or-tools/package.nix
@@ -0,0 +1,160 @@
+{
+  abseil-cpp,
+  bzip2,
+  cbc,
+  cmake,
+  DarwinTools, # sw_vers
+  eigen,
+  ensureNewerSourcesForZipFilesHook,
+  fetchFromGitHub,
+  fetchpatch,
+  glpk,
+  highs,
+  lib,
+  pkg-config,
+  protobuf,
+  python,
+  re2,
+  stdenv,
+  swig,
+  unzip,
+  zlib,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "or-tools";
+  version = "9.12";
+
+  src = fetchFromGitHub {
+    owner = "google";
+    repo = "or-tools";
+    tag = "v${version}";
+    hash = "sha256-5rFeAK51+BfjIyu/5f5ptaKMD7Hd20yHa2Vj3O3PkLU=";
+  };
+
+  patches = [
+    # Rebased from https://build.opensuse.org/public/source/science/google-or-tools/0001-Do-not-try-to-copy-pybind11_abseil-status-extension-.patch?rev=19
+    ./0001-Do-not-try-to-copy-pybind11_abseil-status-extension-.patch
+    (fetchpatch {
+      name = "0001-Revert-python-Fix-python-install-on-windows-breaks-L.patch";
+      url = "https://build.opensuse.org/public/source/science/google-or-tools/0001-Revert-python-Fix-python-install-on-windows-breaks-L.patch?rev=19";
+      hash = "sha256-BNB3KlgjpWcZtb9e68Jkc/4xC4K0c+Iisw0eS6ltYXE=";
+    })
+    (fetchpatch {
+      name = "0001-Fix-up-broken-CMake-rules-for-bundled-pybind-stuff.patch";
+      url = "https://build.opensuse.org/public/source/science/google-or-tools/0001-Fix-up-broken-CMake-rules-for-bundled-pybind-stuff.patch?rev=19";
+      hash = "sha256-r38ZbRkEW1ZvJb0Uf56c0+HcnfouZZJeEYlIK7quSjQ=";
+    })
+  ];
+
+  # or-tools normally attempts to build Protobuf for the build platform when
+  # cross-compiling. Instead, just tell it where to find protoc.
+  postPatch =
+    ''
+      echo "set(PROTOC_PRG $(type -p protoc))" > cmake/host.cmake
+    ''
+    # Patches from OpenSUSE:
+    # https://build.opensuse.org/projects/science/packages/google-or-tools/files/google-or-tools.spec?expand=1
+    + ''
+      sed -i -e '/CMAKE_DEPENDENT_OPTION(INSTALL_DOC/ s/BUILD_CXX AND BUILD_DOC/BUILD_CXX/' CMakeLists.txt
+      find . -iname \*CMakeLists.txt -exec sed -i -e 's/pybind11_native_proto_caster/pybind11_protobuf::pybind11_native_proto_caster/' '{}' \;
+      sed -i -e 's/TARGET pybind11_native_proto_caster/TARGET pybind11_protobuf::pybind11_native_proto_caster/' cmake/check_deps.cmake
+      sed -i -e "/protobuf/ { s/.*,/'protobuf >= 5.26',/ }" ortools/python/setup.py.in
+    '';
+
+  cmakeFlags = [
+    "-DBUILD_DEPS=OFF"
+    "-DBUILD_PYTHON=ON"
+    "-DBUILD_pybind11=OFF"
+    "-DCMAKE_INSTALL_BINDIR=bin"
+    "-DCMAKE_INSTALL_INCLUDEDIR=include"
+    "-DCMAKE_INSTALL_LIBDIR=lib"
+    "-DFETCH_PYTHON_DEPS=OFF"
+    "-DUSE_GLPK=ON"
+    "-DUSE_SCIP=OFF"
+    "-DPython3_EXECUTABLE=${python.pythonOnBuildForHost.interpreter}"
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ "-DCMAKE_MACOSX_RPATH=OFF" ];
+
+  strictDeps = true;
+
+  nativeBuildInputs =
+    [
+      cmake
+      ensureNewerSourcesForZipFilesHook
+      pkg-config
+      python.pythonOnBuildForHost
+      swig
+      unzip
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      DarwinTools
+    ]
+    ++ (with python.pythonOnBuildForHost.pkgs; [
+      pip
+      mypy-protobuf
+      mypy
+    ]);
+  buildInputs = [
+    abseil-cpp
+    bzip2
+    cbc
+    eigen
+    glpk
+    python.pkgs.absl-py
+    python.pkgs.pybind11
+    python.pkgs.pybind11-abseil
+    python.pkgs.pybind11-protobuf
+    python.pkgs.pytest
+    python.pkgs.scipy
+    python.pkgs.setuptools
+    python.pkgs.wheel
+    re2
+    zlib
+  ];
+  propagatedBuildInputs = [
+    abseil-cpp
+    highs
+    protobuf
+    (python.pkgs.protobuf.override { protobuf = protobuf; })
+    python.pkgs.numpy
+    python.pkgs.pandas
+    python.pkgs.immutabledict
+  ];
+  nativeCheckInputs = [
+    python.pkgs.matplotlib
+    python.pkgs.virtualenv
+  ];
+
+  # some tests fail on linux and hang on darwin
+  doCheck = false;
+
+  preCheck = ''
+    export LD_LIBRARY_PATH=$LD_LIBRARY_PATH''${LD_LIBRARY_PATH:+:}$PWD/lib
+  '';
+
+  # This extra configure step prevents the installer from littering
+  # $out/bin with sample programs that only really function as tests,
+  # and disables the upstream installation of a zipped Python egg that
+  # can’t be imported with our Python setup.
+  installPhase = ''
+    cmake . -DBUILD_EXAMPLES=OFF -DBUILD_PYTHON=OFF -DBUILD_SAMPLES=OFF
+    cmake --install .
+    pip install --prefix="$python" python/
+  '';
+
+  outputs = [
+    "out"
+    "python"
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/google/or-tools";
+    license = licenses.asl20;
+    description = ''
+      Google's software suite for combinatorial optimization.
+    '';
+    mainProgram = "fzn-cp-sat";
+    maintainers = with maintainers; [ andersk ];
+    platforms = with platforms; linux ++ darwin;
+  };
+}
diff --git a/pkgs/development/libraries/science/math/or-tools/0001-Do-not-try-to-copy-pybind11_abseil-status-extension-.patch b/pkgs/development/libraries/science/math/or-tools/0001-Do-not-try-to-copy-pybind11_abseil-status-extension-.patch
deleted file mode 100644
index b3529481eb8e..000000000000
--- a/pkgs/development/libraries/science/math/or-tools/0001-Do-not-try-to-copy-pybind11_abseil-status-extension-.patch
+++ /dev/null
@@ -1,41 +0,0 @@
---- a/cmake/python.cmake
-+++ b/cmake/python.cmake
-@@ -322,7 +322,6 @@
- file(GENERATE OUTPUT ${PYTHON_PROJECT_DIR}/linear_solver/__init__.py CONTENT "")
- file(GENERATE OUTPUT ${PYTHON_PROJECT_DIR}/linear_solver/python/__init__.py CONTENT "")
- if(BUILD_MATH_OPT)
--  file(GENERATE OUTPUT ${PYTHON_PROJECT_DIR}/../pybind11_abseil/__init__.py CONTENT "")
-   file(GENERATE OUTPUT ${PYTHON_PROJECT_DIR}/math_opt/__init__.py CONTENT "")
-   file(GENERATE OUTPUT ${PYTHON_PROJECT_DIR}/math_opt/core/__init__.py CONTENT "")
-   file(GENERATE OUTPUT ${PYTHON_PROJECT_DIR}/math_opt/core/python/__init__.py CONTENT "")
-@@ -635,9 +634,6 @@
-   COMMAND ${CMAKE_COMMAND} -E
-    $<IF:$<BOOL:${BUILD_MATH_OPT}>,copy,true>
-    $<TARGET_FILE:math_opt_pybind11> ${PYTHON_PROJECT}/math_opt/core/python
--  COMMAND ${CMAKE_COMMAND} -E
--   $<IF:$<BOOL:${BUILD_MATH_OPT}>,copy,true>
--   $<TARGET_FILE:status_py_extension_stub> ${PYTHON_PROJECT}/../pybind11_abseil
-   COMMAND ${CMAKE_COMMAND} -E
-    $<IF:$<TARGET_EXISTS:pdlp_pybind11>,copy,true>
-    $<$<TARGET_EXISTS:pdlp_pybind11>:$<TARGET_FILE:pdlp_pybind11>> ${PYTHON_PROJECT}/pdlp/python
-@@ -696,7 +692,6 @@
-   COMMAND ${stubgen_EXECUTABLE} -p ortools.constraint_solver.pywrapcp --output .
-   COMMAND ${stubgen_EXECUTABLE} -p ortools.linear_solver.pywraplp --output .
-   COMMAND ${stubgen_EXECUTABLE} -p ortools.linear_solver.python.model_builder_helper --output .
--  COMMAND ${stubgen_EXECUTABLE} -p pybind11_abseil.status --output .
-   COMMAND ${stubgen_EXECUTABLE} -p ortools.math_opt.core.python.solver --output .
-   COMMAND ${stubgen_EXECUTABLE} -p ortools.pdlp.python.pdlp --output .
-   COMMAND ${stubgen_EXECUTABLE} -p ortools.sat.python.cp_model_helper --output .
---- a/ortools/python/setup.py.in
-+++ b/ortools/python/setup.py.in
-@@ -83,10 +83,6 @@
-             '*.pyi',
-             'py.typed'
-         ],
--        'pybind11_abseil':[
--            '$<TARGET_FILE_NAME:status_py_extension_stub>',
--            '*.pyi'
--        ],
-         '@PYTHON_PROJECT@.math_opt':['*.pyi'],
-         '@PYTHON_PROJECT@.math_opt.core.python':[
-             '$<TARGET_FILE_NAME:math_opt_pybind11>',
diff --git a/pkgs/development/libraries/science/math/or-tools/default.nix b/pkgs/development/libraries/science/math/or-tools/default.nix
deleted file mode 100644
index 4457003bbadf..000000000000
--- a/pkgs/development/libraries/science/math/or-tools/default.nix
+++ /dev/null
@@ -1,160 +0,0 @@
-{
-  abseil-cpp,
-  bzip2,
-  cbc,
-  cmake,
-  DarwinTools, # sw_vers
-  eigen,
-  ensureNewerSourcesForZipFilesHook,
-  fetchFromGitHub,
-  fetchpatch,
-  glpk,
-  highs,
-  lib,
-  pkg-config,
-  protobuf,
-  python,
-  re2,
-  stdenv,
-  swig,
-  unzip,
-  zlib,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "or-tools";
-  version = "9.12";
-
-  src = fetchFromGitHub {
-    owner = "google";
-    repo = "or-tools";
-    tag = "v${version}";
-    hash = "sha256-5rFeAK51+BfjIyu/5f5ptaKMD7Hd20yHa2Vj3O3PkLU=";
-  };
-
-  patches = [
-    # Rebased from https://build.opensuse.org/public/source/science/google-or-tools/0001-Do-not-try-to-copy-pybind11_abseil-status-extension-.patch?rev=19
-    ./0001-Do-not-try-to-copy-pybind11_abseil-status-extension-.patch
-    (fetchpatch {
-      name = "0001-Revert-python-Fix-python-install-on-windows-breaks-L.patch";
-      url = "https://build.opensuse.org/public/source/science/google-or-tools/0001-Revert-python-Fix-python-install-on-windows-breaks-L.patch?rev=19";
-      hash = "sha256-BNB3KlgjpWcZtb9e68Jkc/4xC4K0c+Iisw0eS6ltYXE=";
-    })
-    (fetchpatch {
-      name = "0001-Fix-up-broken-CMake-rules-for-bundled-pybind-stuff.patch";
-      url = "https://build.opensuse.org/public/source/science/google-or-tools/0001-Fix-up-broken-CMake-rules-for-bundled-pybind-stuff.patch?rev=19";
-      hash = "sha256-r38ZbRkEW1ZvJb0Uf56c0+HcnfouZZJeEYlIK7quSjQ=";
-    })
-  ];
-
-  # or-tools normally attempts to build Protobuf for the build platform when
-  # cross-compiling. Instead, just tell it where to find protoc.
-  postPatch =
-    ''
-      echo "set(PROTOC_PRG $(type -p protoc))" > cmake/host.cmake
-    ''
-    # Patches from OpenSUSE:
-    # https://build.opensuse.org/projects/science/packages/google-or-tools/files/google-or-tools.spec?expand=1
-    + ''
-      sed -i -e '/CMAKE_DEPENDENT_OPTION(INSTALL_DOC/ s/BUILD_CXX AND BUILD_DOC/BUILD_CXX/' CMakeLists.txt
-      find . -iname \*CMakeLists.txt -exec sed -i -e 's/pybind11_native_proto_caster/pybind11_protobuf::pybind11_native_proto_caster/' '{}' \;
-      sed -i -e 's/TARGET pybind11_native_proto_caster/TARGET pybind11_protobuf::pybind11_native_proto_caster/' cmake/check_deps.cmake
-      sed -i -e "/protobuf/ { s/.*,/'protobuf >= 5.26',/ }" ortools/python/setup.py.in
-    '';
-
-  cmakeFlags = [
-    "-DBUILD_DEPS=OFF"
-    "-DBUILD_PYTHON=ON"
-    "-DBUILD_pybind11=OFF"
-    "-DCMAKE_INSTALL_BINDIR=bin"
-    "-DCMAKE_INSTALL_INCLUDEDIR=include"
-    "-DCMAKE_INSTALL_LIBDIR=lib"
-    "-DFETCH_PYTHON_DEPS=OFF"
-    "-DUSE_GLPK=ON"
-    "-DUSE_SCIP=OFF"
-    "-DPython3_EXECUTABLE=${python.pythonOnBuildForHost.interpreter}"
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ "-DCMAKE_MACOSX_RPATH=OFF" ];
-
-  strictDeps = true;
-
-  nativeBuildInputs =
-    [
-      cmake
-      ensureNewerSourcesForZipFilesHook
-      pkg-config
-      python.pythonOnBuildForHost
-      swig
-      unzip
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      DarwinTools
-    ]
-    ++ (with python.pythonOnBuildForHost.pkgs; [
-      pip
-      mypy-protobuf
-      mypy
-    ]);
-  buildInputs = [
-    abseil-cpp
-    bzip2
-    cbc
-    eigen
-    glpk
-    python.pkgs.absl-py
-    python.pkgs.pybind11
-    python.pkgs.pybind11-abseil
-    python.pkgs.pybind11-protobuf
-    python.pkgs.pytest
-    python.pkgs.scipy
-    python.pkgs.setuptools
-    python.pkgs.wheel
-    re2
-    zlib
-  ];
-  propagatedBuildInputs = [
-    abseil-cpp
-    highs
-    protobuf
-    (python.pkgs.protobuf.override { protobuf = protobuf; })
-    python.pkgs.numpy
-    python.pkgs.pandas
-    python.pkgs.immutabledict
-  ];
-  nativeCheckInputs = [
-    python.pkgs.matplotlib
-    python.pkgs.virtualenv
-  ];
-
-  # some tests fail on linux and hang on darwin
-  doCheck = false;
-
-  preCheck = ''
-    export LD_LIBRARY_PATH=$LD_LIBRARY_PATH''${LD_LIBRARY_PATH:+:}$PWD/lib
-  '';
-
-  # This extra configure step prevents the installer from littering
-  # $out/bin with sample programs that only really function as tests,
-  # and disables the upstream installation of a zipped Python egg that
-  # can’t be imported with our Python setup.
-  installPhase = ''
-    cmake . -DBUILD_EXAMPLES=OFF -DBUILD_PYTHON=OFF -DBUILD_SAMPLES=OFF
-    cmake --install .
-    pip install --prefix="$python" python/
-  '';
-
-  outputs = [
-    "out"
-    "python"
-  ];
-
-  meta = with lib; {
-    homepage = "https://github.com/google/or-tools";
-    license = licenses.asl20;
-    description = ''
-      Google's software suite for combinatorial optimization.
-    '';
-    mainProgram = "fzn-cp-sat";
-    maintainers = with maintainers; [ andersk ];
-    platforms = with platforms; linux ++ darwin;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 99c189b702a0..11f192274081 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18155,7 +18155,7 @@ with pkgs;
     nodejs = nodejs_20;
   };
 
-  or-tools = callPackage ../development/libraries/science/math/or-tools {
+  or-tools = callPackage ../by-name/or/or-tools/package.nix {
     inherit (darwin) DarwinTools;
     python = python3;
     protobuf = protobuf_29.override {
