From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] yosys: move to by-name
Date: Thu, 10 Apr 2025 07:59:31 +0000
Message-ID: <397611.patch.9720de3f1f7f@nixpkgs.nixlore.dev>
In-Reply-To: <397611@nixpkgs.nixlore.dev>
References: <397611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397611/commits/9720de3f1f7f8ad28cf3fafbf1349037ce2895d6
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yo/yosys/fix-clang-build.patch   |  39 ++++
 pkgs/by-name/yo/yosys/package.nix             | 186 ++++++++++++++++++
 .../by-name/yo/yosys/plugin-search-dirs.patch |  45 +++++
 pkgs/by-name/yo/yosys/setup-hook.sh           |   5 +
 pkgs/development/compilers/yosys/default.nix  | 186 ------------------
 .../compilers/yosys/fix-clang-build.patch     |  39 ----
 .../compilers/yosys/plugin-search-dirs.patch  |  45 -----
 .../development/compilers/yosys/setup-hook.sh |   5 -
 pkgs/top-level/all-packages.nix               |   1 -
 9 files changed, 275 insertions(+), 276 deletions(-)
 create mode 100644 pkgs/by-name/yo/yosys/fix-clang-build.patch
 create mode 100644 pkgs/by-name/yo/yosys/package.nix
 create mode 100644 pkgs/by-name/yo/yosys/plugin-search-dirs.patch
 create mode 100644 pkgs/by-name/yo/yosys/setup-hook.sh
 delete mode 100644 pkgs/development/compilers/yosys/default.nix
 delete mode 100644 pkgs/development/compilers/yosys/fix-clang-build.patch
 delete mode 100644 pkgs/development/compilers/yosys/plugin-search-dirs.patch
 delete mode 100644 pkgs/development/compilers/yosys/setup-hook.sh

diff --git a/pkgs/by-name/yo/yosys/fix-clang-build.patch b/pkgs/by-name/yo/yosys/fix-clang-build.patch
new file mode 100644
index 000000000000..05ba4fbc5929
--- /dev/null
+++ b/pkgs/by-name/yo/yosys/fix-clang-build.patch
@@ -0,0 +1,39 @@
+--- a/tests/cxxrtl/run-test.sh
++++ b/tests/cxxrtl/run-test.sh
+@@ -5,7 +5,7 @@ set -ex
+ run_subtest () {
+     local subtest=$1; shift
+ 
+-    ${CC:-gcc} -std=c++11 -O2 -o cxxrtl-test-${subtest} -I../../backends/cxxrtl/runtime test_${subtest}.cc -lstdc++
++    ${CXX:-gcc} -std=c++11 -O2 -o cxxrtl-test-${subtest} -I../../backends/cxxrtl/runtime test_${subtest}.cc -lstdc++
+     ./cxxrtl-test-${subtest}
+ }
+ 
+@@ -14,4 +14,4 @@ run_subtest value_fuzz
+ 
+ # Compile-only test.
+ ../../yosys -p "read_verilog test_unconnected_output.v; proc; clean; write_cxxrtl cxxrtl-test-unconnected_output.cc"
+-${CC:-gcc} -std=c++11 -c -o cxxrtl-test-unconnected_output -I../../backends/cxxrtl/runtime cxxrtl-test-unconnected_output.cc
++${CXX:-gcc} -std=c++11 -c -o cxxrtl-test-unconnected_output -I../../backends/cxxrtl/runtime cxxrtl-test-unconnected_output.cc
+diff --git a/tests/fmt/run-test.sh b/tests/fmt/run-test.sh
+index 998047f83..2a4a59f01 100644
+--- a/tests/fmt/run-test.sh
++++ b/tests/fmt/run-test.sh
+@@ -51,7 +51,7 @@ test_cxxrtl () {
+ 	local subtest=$1; shift
+ 
+ 	../../yosys -p "read_verilog ${subtest}.v; proc; clean; write_cxxrtl -print-output std::cerr yosys-${subtest}.cc"
+-	${CC:-gcc} -std=c++11 -o yosys-${subtest} -I../../backends/cxxrtl/runtime ${subtest}_tb.cc -lstdc++
++	${CXX:-gcc} -std=c++11 -o yosys-${subtest} -I../../backends/cxxrtl/runtime ${subtest}_tb.cc -lstdc++
+ 	./yosys-${subtest} 2>yosys-${subtest}.log
+ 	iverilog -o iverilog-${subtest} ${subtest}.v ${subtest}_tb.v
+ 	./iverilog-${subtest} |grep -v '\$finish called' >iverilog-${subtest}.log
+@@ -69,7 +69,7 @@ diff iverilog-always_full.log iverilog-always_full-1.log
+ 
+ ../../yosys -p "read_verilog display_lm.v" >yosys-display_lm.log
+ ../../yosys -p "read_verilog display_lm.v; write_cxxrtl yosys-display_lm.cc"
+-${CC:-gcc} -std=c++11 -o yosys-display_lm_cc -I../../backends/cxxrtl/runtime display_lm_tb.cc -lstdc++
++${CXX:-gcc} -std=c++11 -o yosys-display_lm_cc -I../../backends/cxxrtl/runtime display_lm_tb.cc -lstdc++
+ ./yosys-display_lm_cc >yosys-display_lm_cc.log
+ for log in yosys-display_lm.log yosys-display_lm_cc.log; do
+ 	grep "^%l: \\\\bot\$" "$log"
diff --git a/pkgs/by-name/yo/yosys/package.nix b/pkgs/by-name/yo/yosys/package.nix
new file mode 100644
index 000000000000..708d1fd40d10
--- /dev/null
+++ b/pkgs/by-name/yo/yosys/package.nix
@@ -0,0 +1,186 @@
+{
+  stdenv,
+  lib,
+  bison,
+  boost,
+  fetchFromGitHub,
+  flex,
+  gtkwave,
+  libffi,
+  makeWrapper,
+  pkg-config,
+  python3,
+  readline,
+  symlinkJoin,
+  tcl,
+  iverilog,
+  zlib,
+  yosys,
+  yosys-bluespec,
+  yosys-ghdl,
+  yosys-symbiflow,
+  enablePython ? true, # enable python binding
+}:
+
+# NOTE: as of late 2020, yosys has switched to an automation robot that
+# automatically tags their repository Makefile with a new build number every
+# day when changes are committed. please MAKE SURE that the version number in
+# the 'version' field exactly matches the YOSYS_VER field in the Yosys
+# makefile!
+#
+# if a change in yosys isn't yet available under a build number like this (i.e.
+# it was very recently merged, within an hour), wait a few hours for the
+# automation robot to tag the new version, like so:
+#
+#     https://github.com/YosysHQ/yosys/commit/71ca9a825309635511b64b3ec40e5e5e9b6ad49b
+#
+# note that while most nix packages for "unstable versions" use a date-based
+# version scheme, synchronizing the nix package version here with the unstable
+# yosys version number helps users report better bugs upstream, and is
+# ultimately less confusing than using dates.
+
+let
+
+  # Provides a wrapper for creating a yosys with the specified plugins preloaded
+  #
+  # Example:
+  #
+  #     my_yosys = yosys.withPlugins (with yosys.allPlugins; [
+  #        fasm
+  #        bluespec
+  #     ]);
+  withPlugins =
+    plugins:
+    let
+      paths = lib.closePropagation plugins;
+      module_flags =
+        with builtins;
+        concatStringsSep " " (map (n: "--add-flags -m --add-flags ${n.plugin}") plugins);
+    in
+    lib.appendToName "with-plugins" (symlinkJoin {
+      inherit (yosys) name;
+      paths = paths ++ [ yosys ];
+      nativeBuildInputs = [ makeWrapper ];
+      postBuild = ''
+        wrapProgram $out/bin/yosys \
+          --set NIX_YOSYS_PLUGIN_DIRS $out/share/yosys/plugins \
+          ${module_flags}
+      '';
+    });
+
+  allPlugins = {
+    bluespec = yosys-bluespec;
+    ghdl = yosys-ghdl;
+  } // (yosys-symbiflow);
+
+  boost_python = boost.override {
+    enablePython = true;
+    python = python3;
+  };
+
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "yosys";
+  version = "0.51";
+
+  src = fetchFromGitHub {
+    owner = "YosysHQ";
+    repo = "yosys";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Y2Gf3CXd1em+4dlIo2+dwfZbqahM3kqG0rZUTjkIZak=";
+    fetchSubmodules = true;
+    leaveDotGit = true;
+    postFetch = ''
+      # set up git hashes as if we used the tarball
+
+      pushd $out
+      git rev-parse HEAD > .gitcommit
+      cd $out/abc
+      git rev-parse HEAD > .gitcommit
+      popd
+
+      # remove .git now that we are through with it
+      find "$out" -name .git -print0 | xargs -0 rm -rf
+    '';
+  };
+
+  enableParallelBuilding = true;
+  nativeBuildInputs = [
+    pkg-config
+    bison
+    flex
+  ];
+  propagatedBuildInputs = [
+    tcl
+    readline
+    libffi
+    zlib
+    (python3.withPackages (
+      pp: with pp; [
+        click
+      ]
+    ))
+  ] ++ lib.optional enablePython boost_python;
+
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+
+  patches = [
+    ./plugin-search-dirs.patch
+    ./fix-clang-build.patch # see https://github.com/YosysHQ/yosys/issues/2011
+  ];
+
+  postPatch = ''
+    substituteInPlace ./Makefile \
+      --replace-fail 'echo UNKNOWN' 'echo ${builtins.substring 0 10 finalAttrs.src.rev}'
+
+    patchShebangs tests ./misc/yosys-config.in
+  '';
+
+  preBuild =
+    ''
+      chmod -R u+w .
+      make config-${if stdenv.cc.isClang or false then "clang" else "gcc"}
+
+      if ! grep -q "YOSYS_VER := $version" Makefile; then
+        echo "ERROR: yosys version in Makefile isn't equivalent to version of the nix package (allegedly ${finalAttrs.version}), failing."
+        exit 1
+      fi
+    ''
+    + lib.optionalString enablePython ''
+      echo "ENABLE_PYOSYS := 1" >> Makefile.conf
+      echo "PYTHON_DESTDIR := $out/${python3.sitePackages}" >> Makefile.conf
+      echo "BOOST_PYTHON_LIB := -lboost_python${lib.versions.major python3.version}${lib.versions.minor python3.version}" >> Makefile.conf
+    '';
+
+  preCheck = ''
+    # autotest.sh automatically compiles a utility during startup if it's out of date.
+    # having N check jobs race to do that creates spurious codesigning failures on macOS.
+    # run it once without asking it to do anything so that compilation is done before the jobs start.
+    tests/tools/autotest.sh
+  '';
+
+  checkTarget = "test";
+  doCheck = true;
+  nativeCheckInputs = [
+    gtkwave
+    iverilog
+  ];
+
+  setupHook = ./setup-hook.sh;
+
+  passthru = {
+    inherit withPlugins allPlugins;
+  };
+
+  meta = with lib; {
+    description = "Open RTL synthesis framework and tools";
+    homepage = "https://yosyshq.net/yosys/";
+    license = licenses.isc;
+    platforms = platforms.all;
+    maintainers = with maintainers; [
+      shell
+      thoughtpolice
+      Luflosi
+    ];
+  };
+})
diff --git a/pkgs/by-name/yo/yosys/plugin-search-dirs.patch b/pkgs/by-name/yo/yosys/plugin-search-dirs.patch
new file mode 100644
index 000000000000..354eeddbc2e1
--- /dev/null
+++ b/pkgs/by-name/yo/yosys/plugin-search-dirs.patch
@@ -0,0 +1,45 @@
+diff --git i/passes/cmds/plugin.cc w/passes/cmds/plugin.cc
+index 08b4aa8c4..f00f540e9 100644
+--- i/passes/cmds/plugin.cc
++++ w/passes/cmds/plugin.cc
+@@ -87,15 +87,33 @@ void load_plugin(std::string filename, std::vector<std::string> aliases)
+ 
+ 			// We were unable to open the file, try to do so from the plugin directory
+ 			if (hdl == NULL && orig_filename.find('/') == std::string::npos) {
+-				hdl = dlopen([orig_filename]() {
+-					std::string new_path = proc_share_dirname() + "plugins/" + orig_filename;
++                            std::string install_dir = proc_share_dirname() + "plugins";
+ 
+-					// Check if we need to append .so
+-					if (new_path.find(".so") == std::string::npos)
+-						new_path.append(".so");
++				vector<string> all_dirs;
++				all_dirs.push_back(install_dir);
+ 
+-					return new_path;
+-				}().c_str(), RTLD_LAZY|RTLD_LOCAL);
++				char* plugin_dirs = getenv("NIX_YOSYS_PLUGIN_DIRS");
++				if (plugin_dirs != NULL) {
++					std::string p(plugin_dirs), t;
++					std::stringstream ss(p);
++
++					while(std::getline(ss, t, ':')) {
++						all_dirs.push_back(t);
++					}
++				}
++
++				for (auto dir : all_dirs) {
++					hdl = dlopen([dir, orig_filename]() {
++						std::string new_path = dir + "/" + orig_filename;
++
++						// Check if we need to append .so
++						if (new_path.find(".so") == std::string::npos)
++							new_path.append(".so");
++
++						return new_path;
++					}().c_str(), RTLD_LAZY|RTLD_LOCAL);
++					if (hdl != NULL) break;
++                                }
+ 			}
+ 
+ 			if (hdl == NULL)
diff --git a/pkgs/by-name/yo/yosys/setup-hook.sh b/pkgs/by-name/yo/yosys/setup-hook.sh
new file mode 100644
index 000000000000..d01bbdd1a8c1
--- /dev/null
+++ b/pkgs/by-name/yo/yosys/setup-hook.sh
@@ -0,0 +1,5 @@
+addYosysPluginPath() {
+  addToSearchPath NIX_YOSYS_PLUGIN_DIRS "$1/share/yosys/plugins"
+}
+
+addEnvHooks "$targetOffset" addYosysPluginPath
diff --git a/pkgs/development/compilers/yosys/default.nix b/pkgs/development/compilers/yosys/default.nix
deleted file mode 100644
index 708d1fd40d10..000000000000
--- a/pkgs/development/compilers/yosys/default.nix
+++ /dev/null
@@ -1,186 +0,0 @@
-{
-  stdenv,
-  lib,
-  bison,
-  boost,
-  fetchFromGitHub,
-  flex,
-  gtkwave,
-  libffi,
-  makeWrapper,
-  pkg-config,
-  python3,
-  readline,
-  symlinkJoin,
-  tcl,
-  iverilog,
-  zlib,
-  yosys,
-  yosys-bluespec,
-  yosys-ghdl,
-  yosys-symbiflow,
-  enablePython ? true, # enable python binding
-}:
-
-# NOTE: as of late 2020, yosys has switched to an automation robot that
-# automatically tags their repository Makefile with a new build number every
-# day when changes are committed. please MAKE SURE that the version number in
-# the 'version' field exactly matches the YOSYS_VER field in the Yosys
-# makefile!
-#
-# if a change in yosys isn't yet available under a build number like this (i.e.
-# it was very recently merged, within an hour), wait a few hours for the
-# automation robot to tag the new version, like so:
-#
-#     https://github.com/YosysHQ/yosys/commit/71ca9a825309635511b64b3ec40e5e5e9b6ad49b
-#
-# note that while most nix packages for "unstable versions" use a date-based
-# version scheme, synchronizing the nix package version here with the unstable
-# yosys version number helps users report better bugs upstream, and is
-# ultimately less confusing than using dates.
-
-let
-
-  # Provides a wrapper for creating a yosys with the specified plugins preloaded
-  #
-  # Example:
-  #
-  #     my_yosys = yosys.withPlugins (with yosys.allPlugins; [
-  #        fasm
-  #        bluespec
-  #     ]);
-  withPlugins =
-    plugins:
-    let
-      paths = lib.closePropagation plugins;
-      module_flags =
-        with builtins;
-        concatStringsSep " " (map (n: "--add-flags -m --add-flags ${n.plugin}") plugins);
-    in
-    lib.appendToName "with-plugins" (symlinkJoin {
-      inherit (yosys) name;
-      paths = paths ++ [ yosys ];
-      nativeBuildInputs = [ makeWrapper ];
-      postBuild = ''
-        wrapProgram $out/bin/yosys \
-          --set NIX_YOSYS_PLUGIN_DIRS $out/share/yosys/plugins \
-          ${module_flags}
-      '';
-    });
-
-  allPlugins = {
-    bluespec = yosys-bluespec;
-    ghdl = yosys-ghdl;
-  } // (yosys-symbiflow);
-
-  boost_python = boost.override {
-    enablePython = true;
-    python = python3;
-  };
-
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "yosys";
-  version = "0.51";
-
-  src = fetchFromGitHub {
-    owner = "YosysHQ";
-    repo = "yosys";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-Y2Gf3CXd1em+4dlIo2+dwfZbqahM3kqG0rZUTjkIZak=";
-    fetchSubmodules = true;
-    leaveDotGit = true;
-    postFetch = ''
-      # set up git hashes as if we used the tarball
-
-      pushd $out
-      git rev-parse HEAD > .gitcommit
-      cd $out/abc
-      git rev-parse HEAD > .gitcommit
-      popd
-
-      # remove .git now that we are through with it
-      find "$out" -name .git -print0 | xargs -0 rm -rf
-    '';
-  };
-
-  enableParallelBuilding = true;
-  nativeBuildInputs = [
-    pkg-config
-    bison
-    flex
-  ];
-  propagatedBuildInputs = [
-    tcl
-    readline
-    libffi
-    zlib
-    (python3.withPackages (
-      pp: with pp; [
-        click
-      ]
-    ))
-  ] ++ lib.optional enablePython boost_python;
-
-  makeFlags = [ "PREFIX=${placeholder "out"}" ];
-
-  patches = [
-    ./plugin-search-dirs.patch
-    ./fix-clang-build.patch # see https://github.com/YosysHQ/yosys/issues/2011
-  ];
-
-  postPatch = ''
-    substituteInPlace ./Makefile \
-      --replace-fail 'echo UNKNOWN' 'echo ${builtins.substring 0 10 finalAttrs.src.rev}'
-
-    patchShebangs tests ./misc/yosys-config.in
-  '';
-
-  preBuild =
-    ''
-      chmod -R u+w .
-      make config-${if stdenv.cc.isClang or false then "clang" else "gcc"}
-
-      if ! grep -q "YOSYS_VER := $version" Makefile; then
-        echo "ERROR: yosys version in Makefile isn't equivalent to version of the nix package (allegedly ${finalAttrs.version}), failing."
-        exit 1
-      fi
-    ''
-    + lib.optionalString enablePython ''
-      echo "ENABLE_PYOSYS := 1" >> Makefile.conf
-      echo "PYTHON_DESTDIR := $out/${python3.sitePackages}" >> Makefile.conf
-      echo "BOOST_PYTHON_LIB := -lboost_python${lib.versions.major python3.version}${lib.versions.minor python3.version}" >> Makefile.conf
-    '';
-
-  preCheck = ''
-    # autotest.sh automatically compiles a utility during startup if it's out of date.
-    # having N check jobs race to do that creates spurious codesigning failures on macOS.
-    # run it once without asking it to do anything so that compilation is done before the jobs start.
-    tests/tools/autotest.sh
-  '';
-
-  checkTarget = "test";
-  doCheck = true;
-  nativeCheckInputs = [
-    gtkwave
-    iverilog
-  ];
-
-  setupHook = ./setup-hook.sh;
-
-  passthru = {
-    inherit withPlugins allPlugins;
-  };
-
-  meta = with lib; {
-    description = "Open RTL synthesis framework and tools";
-    homepage = "https://yosyshq.net/yosys/";
-    license = licenses.isc;
-    platforms = platforms.all;
-    maintainers = with maintainers; [
-      shell
-      thoughtpolice
-      Luflosi
-    ];
-  };
-})
diff --git a/pkgs/development/compilers/yosys/fix-clang-build.patch b/pkgs/development/compilers/yosys/fix-clang-build.patch
deleted file mode 100644
index 05ba4fbc5929..000000000000
--- a/pkgs/development/compilers/yosys/fix-clang-build.patch
+++ /dev/null
@@ -1,39 +0,0 @@
---- a/tests/cxxrtl/run-test.sh
-+++ b/tests/cxxrtl/run-test.sh
-@@ -5,7 +5,7 @@ set -ex
- run_subtest () {
-     local subtest=$1; shift
- 
--    ${CC:-gcc} -std=c++11 -O2 -o cxxrtl-test-${subtest} -I../../backends/cxxrtl/runtime test_${subtest}.cc -lstdc++
-+    ${CXX:-gcc} -std=c++11 -O2 -o cxxrtl-test-${subtest} -I../../backends/cxxrtl/runtime test_${subtest}.cc -lstdc++
-     ./cxxrtl-test-${subtest}
- }
- 
-@@ -14,4 +14,4 @@ run_subtest value_fuzz
- 
- # Compile-only test.
- ../../yosys -p "read_verilog test_unconnected_output.v; proc; clean; write_cxxrtl cxxrtl-test-unconnected_output.cc"
--${CC:-gcc} -std=c++11 -c -o cxxrtl-test-unconnected_output -I../../backends/cxxrtl/runtime cxxrtl-test-unconnected_output.cc
-+${CXX:-gcc} -std=c++11 -c -o cxxrtl-test-unconnected_output -I../../backends/cxxrtl/runtime cxxrtl-test-unconnected_output.cc
-diff --git a/tests/fmt/run-test.sh b/tests/fmt/run-test.sh
-index 998047f83..2a4a59f01 100644
---- a/tests/fmt/run-test.sh
-+++ b/tests/fmt/run-test.sh
-@@ -51,7 +51,7 @@ test_cxxrtl () {
- 	local subtest=$1; shift
- 
- 	../../yosys -p "read_verilog ${subtest}.v; proc; clean; write_cxxrtl -print-output std::cerr yosys-${subtest}.cc"
--	${CC:-gcc} -std=c++11 -o yosys-${subtest} -I../../backends/cxxrtl/runtime ${subtest}_tb.cc -lstdc++
-+	${CXX:-gcc} -std=c++11 -o yosys-${subtest} -I../../backends/cxxrtl/runtime ${subtest}_tb.cc -lstdc++
- 	./yosys-${subtest} 2>yosys-${subtest}.log
- 	iverilog -o iverilog-${subtest} ${subtest}.v ${subtest}_tb.v
- 	./iverilog-${subtest} |grep -v '\$finish called' >iverilog-${subtest}.log
-@@ -69,7 +69,7 @@ diff iverilog-always_full.log iverilog-always_full-1.log
- 
- ../../yosys -p "read_verilog display_lm.v" >yosys-display_lm.log
- ../../yosys -p "read_verilog display_lm.v; write_cxxrtl yosys-display_lm.cc"
--${CC:-gcc} -std=c++11 -o yosys-display_lm_cc -I../../backends/cxxrtl/runtime display_lm_tb.cc -lstdc++
-+${CXX:-gcc} -std=c++11 -o yosys-display_lm_cc -I../../backends/cxxrtl/runtime display_lm_tb.cc -lstdc++
- ./yosys-display_lm_cc >yosys-display_lm_cc.log
- for log in yosys-display_lm.log yosys-display_lm_cc.log; do
- 	grep "^%l: \\\\bot\$" "$log"
diff --git a/pkgs/development/compilers/yosys/plugin-search-dirs.patch b/pkgs/development/compilers/yosys/plugin-search-dirs.patch
deleted file mode 100644
index 354eeddbc2e1..000000000000
--- a/pkgs/development/compilers/yosys/plugin-search-dirs.patch
+++ /dev/null
@@ -1,45 +0,0 @@
-diff --git i/passes/cmds/plugin.cc w/passes/cmds/plugin.cc
-index 08b4aa8c4..f00f540e9 100644
---- i/passes/cmds/plugin.cc
-+++ w/passes/cmds/plugin.cc
-@@ -87,15 +87,33 @@ void load_plugin(std::string filename, std::vector<std::string> aliases)
- 
- 			// We were unable to open the file, try to do so from the plugin directory
- 			if (hdl == NULL && orig_filename.find('/') == std::string::npos) {
--				hdl = dlopen([orig_filename]() {
--					std::string new_path = proc_share_dirname() + "plugins/" + orig_filename;
-+                            std::string install_dir = proc_share_dirname() + "plugins";
- 
--					// Check if we need to append .so
--					if (new_path.find(".so") == std::string::npos)
--						new_path.append(".so");
-+				vector<string> all_dirs;
-+				all_dirs.push_back(install_dir);
- 
--					return new_path;
--				}().c_str(), RTLD_LAZY|RTLD_LOCAL);
-+				char* plugin_dirs = getenv("NIX_YOSYS_PLUGIN_DIRS");
-+				if (plugin_dirs != NULL) {
-+					std::string p(plugin_dirs), t;
-+					std::stringstream ss(p);
-+
-+					while(std::getline(ss, t, ':')) {
-+						all_dirs.push_back(t);
-+					}
-+				}
-+
-+				for (auto dir : all_dirs) {
-+					hdl = dlopen([dir, orig_filename]() {
-+						std::string new_path = dir + "/" + orig_filename;
-+
-+						// Check if we need to append .so
-+						if (new_path.find(".so") == std::string::npos)
-+							new_path.append(".so");
-+
-+						return new_path;
-+					}().c_str(), RTLD_LAZY|RTLD_LOCAL);
-+					if (hdl != NULL) break;
-+                                }
- 			}
- 
- 			if (hdl == NULL)
diff --git a/pkgs/development/compilers/yosys/setup-hook.sh b/pkgs/development/compilers/yosys/setup-hook.sh
deleted file mode 100644
index d01bbdd1a8c1..000000000000
--- a/pkgs/development/compilers/yosys/setup-hook.sh
+++ /dev/null
@@ -1,5 +0,0 @@
-addYosysPluginPath() {
-  addToSearchPath NIX_YOSYS_PLUGIN_DIRS "$1/share/yosys/plugins"
-}
-
-addEnvHooks "$targetOffset" addYosysPluginPath
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 80a1ad392d14..cb029e151c62 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6139,7 +6139,6 @@ with pkgs;
     );
 
   # prolog
-  yosys = callPackage ../development/compilers/yosys { };
   yosys-bluespec = callPackage ../development/compilers/yosys/plugins/bluespec.nix { };
   yosys-ghdl = callPackage ../development/compilers/yosys/plugins/ghdl.nix { };
   yosys-synlig = callPackage ../development/compilers/yosys/plugins/synlig.nix { };
