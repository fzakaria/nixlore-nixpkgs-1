From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/34] cuda-modules/cuda/overrides: introduce helper function and add comments about callPackage
Date: Wed, 10 Jan 2024 02:36:46 +0000
Message-ID: <279952.patch.96cc89966d01@nixpkgs.nixlore.dev>
In-Reply-To: <279952@nixpkgs.nixlore.dev>
References: <279952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279952/commits/96cc89966d01d05e22cd36a3cde9eb79ef17794a
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cuda-modules/cuda/overrides.nix           | 613 +++++++++++-------
 pkgs/top-level/cuda-packages.nix              |   2 +-
 2 files changed, 364 insertions(+), 251 deletions(-)

diff --git a/pkgs/development/cuda-modules/cuda/overrides.nix b/pkgs/development/cuda-modules/cuda/overrides.nix
index 31d03dd0fc73..59d4639587ca 100644
--- a/pkgs/development/cuda-modules/cuda/overrides.nix
+++ b/pkgs/development/cuda-modules/cuda/overrides.nix
@@ -1,284 +1,397 @@
-{cudaVersion, lib}:
+# NOTE(@connorbaker): None of the functions in this attribute set should need to access _final or _prev.
+# As such, they are prefixed with an underscore -- everything should be doable with the spliced package sets
+# provided to each function in the attribute set by `final.callPackage`.
 let
-  inherit (lib) attrsets lists strings;
-  # cudaVersionOlder : Version -> Boolean
-  cudaVersionOlder = strings.versionOlder cudaVersion;
-  # cudaVersionAtLeast : Version -> Boolean
-  cudaVersionAtLeast = strings.versionAtLeast cudaVersion;
+  filterAndCreateOverrides =
+    createOverrideAttrs: final: prev:
+    let
+      # It is imperative that we use `final.callPackage` to create these overrides, as it allows us access to the spliced
+      # package sets.
+      inherit (final) callPackage;
 
-  addBuildInputs =
-    drv: buildInputs:
-    drv.overrideAttrs (prevAttrs: {buildInputs = prevAttrs.buildInputs ++ buildInputs;});
+      # NOTE(@connorbaker): We MUST use `lib` from `prev` because the attribute names CAN NOT depend on `final`.
+      inherit (prev.lib.attrsets) filterAttrs mapAttrs;
+      inherit (prev.lib.trivial) pipe;
+    in
+    pipe createOverrideAttrs [
+      # NOTE: Filter out attributes that are not present in the previous version of
+      # the package set. This is necessary to prevent the appearance of attributes
+      # like `cuda_nvcc` in `cudaPackages_10_0, which predates redistributables.
+      (filterAttrs (name: _: prev ? ${name}))
+      # NOTE: It is imperative that we use `final.callPackage` to perform overrides,
+      # as it allows us access to the spliced package sets.
+      # Pass the previous version of the package to the override function.
+      (mapAttrs (name: value: callPackage value { ${name} = prev.${name}; }))
+    ];
 in
-# NOTE: Filter out attributes that are not present in the previous version of
-# the package set. This is necessary to prevent the appearance of attributes
-# like `cuda_nvcc` in `cudaPackages_10_0, which predates redistributables.
-final: prev:
-attrsets.filterAttrs (attr: _: (builtins.hasAttr attr prev)) {
-  libcufile = prev.libcufile.overrideAttrs (
-    prevAttrs: {
-      buildInputs = prevAttrs.buildInputs ++ [
-        final.libcublas.lib
-        final.pkgs.numactl
-        final.pkgs.rdma-core
-      ];
-      # Before 11.7 libcufile depends on itself for some reason.
-      autoPatchelfIgnoreMissingDeps =
-        prevAttrs.autoPatchelfIgnoreMissingDeps
-        ++ lists.optionals (cudaVersionOlder "11.7") [ "libcufile.so.0" ];
-    }
-  );
+filterAndCreateOverrides {
+  libcufile =
+    {
+      cudaOlder,
+      lib,
+      libcublas,
+      libcufile,
+      numactl,
+      rdma-core,
+    }:
+    libcufile.overrideAttrs (
+      prevAttrs: {
+        buildInputs = prevAttrs.buildInputs ++ [
+          libcublas.lib
+          numactl
+          rdma-core
+        ];
+        # Before 11.7 libcufile depends on itself for some reason.
+        autoPatchelfIgnoreMissingDeps =
+          prevAttrs.autoPatchelfIgnoreMissingDeps
+          ++ lib.lists.optionals (cudaOlder "11.7") [ "libcufile.so.0" ];
+      }
+    );
 
-  libcusolver = addBuildInputs prev.libcusolver (
-    # Always depends on this
-    [final.libcublas.lib]
-    # Dependency from 12.0 and on
-    ++ lists.optionals (cudaVersionAtLeast "12.0") [final.libnvjitlink.lib]
-    # Dependency from 12.1 and on
-    ++ lists.optionals (cudaVersionAtLeast "12.1") [final.libcusparse.lib]
-  );
+  libcusolver =
+    {
+      cudaAtLeast,
+      lib,
+      libcublas,
+      libcusolver,
+      libcusparse ? null,
+      libnvjitlink ? null,
+    }:
+    libcusolver.overrideAttrs (
+      prevAttrs: {
+        buildInputs =
+          prevAttrs.buildInputs
+          # Always depends on this
+          ++ [ libcublas.lib ]
+          # Dependency from 12.0 and on
+          ++ lib.lists.optionals (cudaAtLeast "12.0") [ libnvjitlink.lib ]
+          # Dependency from 12.1 and on
+          ++ lib.lists.optionals (cudaAtLeast "12.1") [ libcusparse.lib ];
+      }
+    );
 
-  libcusparse = addBuildInputs prev.libcusparse (
-    lists.optionals (cudaVersionAtLeast "12.0") [final.libnvjitlink.lib]
-  );
+  libcusparse =
+    {
+      cudaAtLeast,
+      lib,
+      libcusparse,
+      libnvjitlink ? null,
+    }:
+    libcusparse.overrideAttrs (
+      prevAttrs: {
+        buildInputs =
+          prevAttrs.buildInputs
+          # Dependency from 12.0 and on
+          ++ lib.lists.optionals (cudaAtLeast "12.0") [ libnvjitlink.lib ];
+      }
+    );
 
-  cuda_cudart = prev.cuda_cudart.overrideAttrs (
-    prevAttrs: {
-      # Remove once cuda-find-redist-features has a special case for libcuda
-      outputs =
-        prevAttrs.outputs
-        ++ lists.optionals (!(builtins.elem "stubs" prevAttrs.outputs)) [ "stubs" ];
+  cuda_cudart =
+    {
+      buildPackages,
+      cuda_cudart,
+      lib,
+    }:
+    cuda_cudart.overrideAttrs (
+      prevAttrs: {
+        # Remove once cuda-find-redist-features has a special case for libcuda
+        outputs =
+          prevAttrs.outputs
+          ++ lib.lists.optionals (!(builtins.elem "stubs" prevAttrs.outputs)) [ "stubs" ];
 
-      allowFHSReferences = false;
+        allowFHSReferences = false;
 
-      # The libcuda stub's pkg-config doesn't follow the general pattern:
-      postPatch =
-        prevAttrs.postPatch or ""
-        + ''
-          while IFS= read -r -d $'\0' path ; do
-            sed -i \
-              -e "s|^libdir\s*=.*/lib\$|libdir=''${!outputLib}/lib/stubs|" \
-              -e "s|^Libs\s*:\(.*\)\$|Libs: \1 -Wl,-rpath,${final.pkgs.addDriverRunpath.driverLink}/lib|" \
-              "$path"
-          done < <(find -iname 'cuda-*.pc' -print0)
-        ''
-        + ''
-          # Namelink may not be enough, add a soname.
-          # Cf. https://gitlab.kitware.com/cmake/cmake/-/issues/25536
-          if [[ -f lib/stubs/libcuda.so && ! -f lib/stubs/libcuda.so.1 ]] ; then
-            ln -s libcuda.so lib/stubs/libcuda.so.1
-          fi
-        '';
+        # The libcuda stub's pkg-config doesn't follow the general pattern:
+        postPatch =
+          prevAttrs.postPatch or ""
+          + ''
+            while IFS= read -r -d $'\0' path ; do
+              sed -i \
+                -e "s|^libdir\s*=.*/lib\$|libdir=''${!outputLib}/lib/stubs|" \
+                -e "s|^Libs\s*:\(.*\)\$|Libs: \1 -Wl,-rpath,${buildPackages.addDriverRunpath.driverLink}/lib|" \
+                "$path"
+            done < <(find -iname 'cuda-*.pc' -print0)
+          ''
+          + ''
+            # Namelink may not be enough, add a soname.
+            # Cf. https://gitlab.kitware.com/cmake/cmake/-/issues/25536
+            if [[ -f lib/stubs/libcuda.so && ! -f lib/stubs/libcuda.so.1 ]] ; then
+              ln -s libcuda.so lib/stubs/libcuda.so.1
+            fi
+          '';
 
-      postFixup =
-        prevAttrs.postFixup or ""
-        + ''
-          moveToOutput lib/stubs "$stubs"
-          ln -s "$stubs"/lib/stubs/* "$stubs"/lib/
-          ln -s "$stubs"/lib/stubs "''${!outputLib}/lib/stubs"
-        '';
-    }
-  );
+        postFixup =
+          prevAttrs.postFixup or ""
+          + ''
+            moveToOutput lib/stubs "$stubs"
+            ln -s "$stubs"/lib/stubs/* "$stubs"/lib/
+            ln -s "$stubs"/lib/stubs "''${!outputLib}/lib/stubs"
+          '';
+      }
+    );
 
-  cuda_compat = prev.cuda_compat.overrideAttrs (
-    prevAttrs: {
-      autoPatchelfIgnoreMissingDeps = prevAttrs.autoPatchelfIgnoreMissingDeps ++ [
-        "libnvrm_gpu.so"
-        "libnvrm_mem.so"
-        "libnvdla_runtime.so"
-      ];
-      # `cuda_compat` only works on aarch64-linux, and only when building for Jetson devices.
-      badPlatformsConditions = prevAttrs.badPlatformsConditions // {
-        "Trying to use cuda_compat on aarch64-linux targeting non-Jetson devices" =
-          !final.flags.isJetsonBuild;
-      };
-      meta = prevAttrs.meta // {
-        # For cross-compilation, we need the hostPlatform to be included in order to fetch and build the package. This
-        # doesn't change the fact that it won't work on non-Jetson devices, so we only add it when building for Jetson.
-        platforms = prevAttrs.meta.platforms ++ lib.optionals final.flags.isJetsonBuild [ "x86_64-linux" ];
-      };
-    }
-  );
+  cuda_compat =
+    {
+      cuda_compat,
+      flags,
+      lib,
+    }:
+    cuda_compat.overrideAttrs (
+      prevAttrs: {
+        autoPatchelfIgnoreMissingDeps = prevAttrs.autoPatchelfIgnoreMissingDeps ++ [
+          "libnvrm_gpu.so"
+          "libnvrm_mem.so"
+          "libnvdla_runtime.so"
+        ];
+        # `cuda_compat` only works on aarch64-linux, and only when building for Jetson devices.
+        badPlatformsConditions = prevAttrs.badPlatformsConditions // {
+          "Trying to use cuda_compat on aarch64-linux targeting non-Jetson devices" = !flags.isJetsonBuild;
+        };
+        meta = prevAttrs.meta // {
+          # For cross-compilation, we need the hostPlatform to be included in order to fetch and build the package. This
+          # doesn't change the fact that it won't work on non-Jetson devices, so we only add it when building for Jetson.
+          platforms = prevAttrs.meta.platforms ++ lib.lists.optionals flags.isJetsonBuild [ "x86_64-linux" ];
+        };
+      }
+    );
 
-  cuda_gdb = addBuildInputs prev.cuda_gdb (
-    # x86_64 only needs gmp from 12.0 and on
-    lists.optionals (cudaVersionAtLeast "12.0") [final.pkgs.gmp]
-  );
+  cuda_gdb =
+    {
+      cuda_gdb,
+      cudaAtLeast,
+      gmp,
+      lib,
+    }:
+    cuda_gdb.overrideAttrs (
+      prevAttrs: {
+        buildInputs =
+          prevAttrs.buildInputs
+          # x86_64 only needs gmp from 12.0 and on
+          ++ lib.lists.optionals (cudaAtLeast "11.0") [ gmp ];
+      }
+    );
 
-  cuda_nvcc = prev.cuda_nvcc.overrideAttrs (
-    oldAttrs:
-    let
-      # This replicates the logic in stdenvAdapters.useLibsFrom, except we use
-      # gcc from pkgsHostTarget and not from buildPackages.
-      ccForLibs-wrapper = final.pkgs.stdenv.cc;
-      gccMajorVersion = final.nvccCompatibilities.${cudaVersion}.gccMaxMajorVersion;
-      cc = final.pkgs.wrapCCWith {
-        cc = final.pkgs."gcc${gccMajorVersion}".cc;
-        useCcForLibs = true;
-        gccForLibs = ccForLibs-wrapper.cc;
-      };
-    in
+  cuda_nvcc =
     {
+      backendStdenv,
+      buildPackages,
+      cuda_cudart,
+      cuda_nvcc,
+      cudaAtLeast,
+      cudaOlder,
+      lib,
+      setupCudaHook,
+    }:
+    cuda_nvcc.overrideAttrs (
+      prevAttrs: {
+        # Remove once cuda-find-redist-features has a special case for libcuda
+        outputs =
+          prevAttrs.outputs
+          ++ lib.lists.optionals (!(builtins.elem "lib" prevAttrs.outputs)) [ "lib" ];
 
-      outputs = oldAttrs.outputs ++ lists.optionals (!(builtins.elem "lib" oldAttrs.outputs)) [ "lib" ];
+        # Patch the nvcc.profile.
+        # Syntax:
+        # - `=` for assignment,
+        # - `?=` for conditional assignment,
+        # - `+=` to "prepend",
+        # - `=+` to "append".
 
-      # Patch the nvcc.profile.
-      # Syntax:
-      # - `=` for assignment,
-      # - `?=` for conditional assignment,
-      # - `+=` to "prepend",
-      # - `=+` to "append".
+        # Cf. https://web.archive.org/web/20230308044351/https://arcb.csc.ncsu.edu/~mueller/cluster/nvidia/2.0/nvcc_2.0.pdf
 
-      # Cf. https://web.archive.org/web/20230308044351/https://arcb.csc.ncsu.edu/~mueller/cluster/nvidia/2.0/nvcc_2.0.pdf
+        # We set all variables with the lowest priority (=+), but we do force
+        # nvcc to use the fixed backend toolchain. Cf. comments in
+        # backend-stdenv.nix
 
-      # We set all variables with the lowest priority (=+), but we do force
-      # nvcc to use the fixed backend toolchain. Cf. comments in
-      # backend-stdenv.nix
+        nativeBuildInputs = prevAttrs.nativeBuildInputs ++ [ backendStdenv.cc ];
 
-      postPatch =
-        (oldAttrs.postPatch or "")
-        + ''
-          substituteInPlace bin/nvcc.profile \
-            --replace \
-              '$(TOP)/lib' \
-              "''${!outputLib}/lib" \
-            --replace \
-              '$(TOP)/$(_NVVM_BRANCH_)' \
-              "''${!outputBin}/nvvm" \
-            --replace \
-              '$(TOP)/$(_TARGET_DIR_)/include' \
-              "''${!outputDev}/include"
+        postPatch =
+          (prevAttrs.postPatch or "")
+          + ''
+            echo "Running the cuda_nvcc postPatch"
+            substituteInPlace bin/nvcc.profile \
+              --replace \
+                '$(TOP)/lib' \
+                "''${!outputLib}/lib" \
+              --replace \
+                '$(TOP)/$(_NVVM_BRANCH_)' \
+                "''${!outputBin}/nvvm" \
+              --replace \
+                '$(TOP)/$(_TARGET_DIR_)/include' \
+                "''${!outputDev}/include"
 
-          cat << EOF >> bin/nvcc.profile
+            cat << EOF >> bin/nvcc.profile
 
-          # Fix a compatible backend compiler
-          PATH += ${lib.getBin cc}/bin:
+            # Fix a compatible backend compiler
+            PATH += ${lib.getBin backendStdenv.cc}/bin:
 
-          # Expose the split-out nvvm
-          LIBRARIES =+ -L''${!outputBin}/nvvm/lib
-          INCLUDES =+ -I''${!outputBin}/nvvm/include
+            # Expose the split-out nvvm
+            LIBRARIES =+ -L''${!outputBin}/nvvm/lib
+            INCLUDES =+ -I''${!outputBin}/nvvm/include
 
-          # Expose cudart and the libcuda stubs
-          LIBRARIES =+ -L$static/lib" "-L${final.cuda_cudart.lib}/lib -L${final.cuda_cudart.lib}/lib/stubs
-          INCLUDES =+ -I${final.cuda_cudart.dev}/include
-          EOF
-        '';
+            # Expose cudart and the libcuda stubs
+            LIBRARIES =+ -L$static/lib" "-L${cuda_cudart.lib}/lib -L${cuda_cudart.lib}/lib/stubs
+            INCLUDES =+ -I${cuda_cudart.dev}/include
+            EOF
+          '';
 
-      propagatedBuildInputs = [ final.setupCudaHook ];
+        propagatedNativeBuildInputs = [ setupCudaHook ];
 
-      postInstall =
-        (oldAttrs.postInstall or "")
-        + ''
-          moveToOutput "nvvm" "''${!outputBin}"
-        '';
+        postInstall =
+          (prevAttrs.postInstall or "")
+          + ''
+            moveToOutput "nvvm" "''${!outputBin}"
+          '';
 
-      # The nvcc and cicc binaries contain hard-coded references to /usr
-      allowFHSReferences = true;
+        # The nvcc and cicc binaries contain hard-coded references to /usr
+        allowFHSReferences = true;
 
-      meta = (oldAttrs.meta or { }) // {
-        mainProgram = "nvcc";
-      };
-    }
-  );
+        meta = (prevAttrs.meta or { }) // {
+          mainProgram = "nvcc";
+        };
+      }
+    );
 
-  cuda_nvprof = prev.cuda_nvprof.overrideAttrs (
-    prevAttrs: {buildInputs = prevAttrs.buildInputs ++ [final.cuda_cupti.lib];}
-  );
+  cuda_nvprof =
+    { cuda_cupti, cuda_nvprof }:
+    cuda_nvprof.overrideAttrs (
+      prevAttrs: { buildInputs = prevAttrs.buildInputs ++ [ cuda_cupti.lib ]; }
+    );
 
-  cuda_demo_suite = addBuildInputs prev.cuda_demo_suite [
-    final.pkgs.freeglut
-    final.pkgs.libGLU
-    final.pkgs.libglvnd
-    final.pkgs.mesa
-    final.libcufft.lib
-    final.libcurand.lib
-  ];
+  cuda_demo_suite =
+    {
+      cuda_demo_suite,
+      freeglut,
+      lib,
+      libcufft,
+      libcurand,
+      libGLU,
+      libglvnd,
+      mesa,
+    }:
+    cuda_demo_suite.overrideAttrs (
+      prevAttrs: {
+        buildInputs = prevAttrs.buildInputs ++ [
+          freeglut
+          libcufft.lib
+          libcurand.lib
+          libGLU
+          libglvnd
+          mesa
+        ];
+      }
+    );
 
-  nsight_compute = prev.nsight_compute.overrideAttrs (
-    prevAttrs: {
-      nativeBuildInputs =
-        prevAttrs.nativeBuildInputs
-        ++ (
-          if (strings.versionOlder prev.nsight_compute.version "2022.2.0") then
-            [final.pkgs.qt5.wrapQtAppsHook]
-          else
-            [final.pkgs.qt6.wrapQtAppsHook]
-        );
-      buildInputs =
-        prevAttrs.buildInputs
-        ++ (
-          if (strings.versionOlder prev.nsight_compute.version "2022.2.0") then
-            [final.pkgs.qt5.qtwebview]
-          else
-            [final.pkgs.qt6.qtwebview]
-        );
-    }
-  );
+  nsight_compute =
+    {
+      lib,
+      nsight_compute,
+      qt5 ? null,
+      qt6 ? null,
+    }:
+    nsight_compute.overrideAttrs (
+      prevAttrs: {
+        nativeBuildInputs =
+          prevAttrs.nativeBuildInputs
+          ++ (
+            if (lib.strings.versionOlder prevAttrs.version "2022.2.0") then
+              [ qt5.wrapQtAppsHook ]
+            else
+              [ qt6.wrapQtAppsHook ]
+          );
+        buildInputs =
+          prevAttrs.buildInputs
+          ++ (
+            if (lib.strings.versionOlder prevAttrs.version "2022.2.0") then
+              [ qt5.qtwebview ]
+            else
+              [ qt6.qtwebview ]
+          );
+      }
+    );
 
-  nsight_systems = prev.nsight_systems.overrideAttrs (
-    prevAttrs:
-    let
-      qt = if lib.versionOlder prevAttrs.version "2022.4.2.1" then final.pkgs.qt5 else final.pkgs.qt6;
-      qtwayland =
-        if lib.versions.major qt.qtbase.version == "5" then
-          lib.getBin qt.qtwayland
-        else
-          lib.getLib qt.qtwayland;
-      qtWaylandPlugins = "${qtwayland}/${qt.qtbase.qtPluginPrefix}";
-    in
+  nsight_systems =
     {
-      # An ad hoc replacement for
-      # https://github.com/ConnorBaker/cuda-redist-find-features/issues/11
-      env.rmPatterns = toString [
-        "nsight-systems/*/*/libQt*"
-        "nsight-systems/*/*/libstdc*"
-        "nsight-systems/*/*/libboost*"
-        "nsight-systems/*/*/lib{ssl,ssh,crypto}*"
-        "nsight-systems/*/*/lib{arrow,jpeg}*"
-        "nsight-systems/*/*/Mesa"
-        "nsight-systems/*/*/python/bin/python"
-        "nsight-systems/*/*/libexec"
-        "nsight-systems/*/*/Plugins"
-      ];
-      postPatch =
-        prevAttrs.postPatch or ""
-        + ''
-          for path in $rmPatterns ; do
-            rm -r "$path"
-          done
-        '';
-      nativeBuildInputs = prevAttrs.nativeBuildInputs ++ [ qt.wrapQtAppsHook ];
-      buildInputs = prevAttrs.buildInputs ++ [
-        final.cuda_cudart.stubs
-        final.pkgs.alsa-lib
-        final.pkgs.boost178
-        final.pkgs.e2fsprogs
-        final.pkgs.gst_all_1.gst-plugins-base
-        final.pkgs.gst_all_1.gstreamer
-        final.pkgs.nss
-        final.pkgs.numactl
-        final.pkgs.pulseaudio
-        final.pkgs.rdma-core
-        final.pkgs.ucx
-        final.pkgs.wayland
-        final.pkgs.xorg.libXcursor
-        final.pkgs.xorg.libXdamage
-        final.pkgs.xorg.libXrandr
-        final.pkgs.xorg.libXtst
-        qt.qtbase
-        (qt.qtdeclarative or qt.full)
-        (qt.qtsvg or qt.full)
-        qtWaylandPlugins
-      ];
+      alsa-lib,
+      boost178,
+      cuda_cudart,
+      cudaOlder,
+      e2fsprogs,
+      gst_all_1,
+      lib,
+      nsight_systems,
+      nss,
+      numactl,
+      pulseaudio,
+      qt5 ? null,
+      qt6 ? null,
+      rdma-core,
+      ucx,
+      wayland,
+      xorg,
+    }:
+    nsight_systems.overrideAttrs (
+      prevAttrs:
+      let
+        qt = if lib.strings.versionOlder prevAttrs.version "2022.4.2.1" then qt5 else qt6;
+        qtwayland =
+          if lib.versions.major qt.qtbase.version == "5" then
+            lib.getBin qt.qtwayland
+          else
+            lib.getLib qt.qtwayland;
+        qtWaylandPlugins = "${qtwayland}/${qt.qtbase.qtPluginPrefix}";
+      in
+      {
+        # An ad hoc replacement for
+        # https://github.com/ConnorBaker/cuda-redist-find-features/issues/11
+        env.rmPatterns = toString [
+          "nsight-systems/*/*/libQt*"
+          "nsight-systems/*/*/libstdc*"
+          "nsight-systems/*/*/libboost*"
+          "nsight-systems/*/*/lib{ssl,ssh,crypto}*"
+          "nsight-systems/*/*/lib{arrow,jpeg}*"
+          "nsight-systems/*/*/Mesa"
+          "nsight-systems/*/*/python/bin/python"
+          "nsight-systems/*/*/libexec"
+          "nsight-systems/*/*/Plugins"
+        ];
+        postPatch =
+          prevAttrs.postPatch or ""
+          + ''
+            for path in $rmPatterns ; do
+              rm -r "$path"
+            done
+          '';
+        nativeBuildInputs = prevAttrs.nativeBuildInputs ++ [ qt.wrapQtAppsHook ];
+        buildInputs = prevAttrs.buildInputs ++ [
+          (qt.qtdeclarative or qt.full)
+          (qt.qtsvg or qt.full)
+          cuda_cudart.stubs
+          gst_all_1.gst-plugins-base
+          gst_all_1.gstreamer
+          nss
+          numactl
+          pulseaudio
+          qt.qtbase
+          qtWaylandPlugins
+          rdma-core
+          ucx
+          wayland
+          xorg.libXcursor
+          xorg.libXdamage
+          xorg.libXrandr
+          xorg.libXtst
+        ];
 
-      # Older releases require boost 1.70 deprecated in Nixpkgs
-      meta.broken = prevAttrs.meta.broken or false || lib.versionOlder final.cudaVersion "11.8";
-    }
-  );
+        # Older releases require boost 1.70 deprecated in Nixpkgs
+        meta.broken = prevAttrs.meta.broken or false || cudaOlder "11.8";
+      }
+    );
 
-  nvidia_driver = prev.nvidia_driver.overrideAttrs {
-    # No need to support this package as we have drivers already
-    # in linuxPackages.
-    meta.broken = true;
-  };
+  nvidia_driver =
+    { nvidia_driver }:
+    nvidia_driver.overrideAttrs {
+      # No need to support this package as we have drivers already
+      # in linuxPackages.
+      meta.broken = true;
+    };
 }
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index eb0efcb10865..8191d6035cbb 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -87,7 +87,7 @@ let
   composedExtension = fixedPoints.composeManyExtensions [
     (builtins.import ../development/cuda-modules/setup-hooks/extension.nix)
     (builtins.import ../development/cuda-modules/cuda/extension.nix {inherit cudaVersion lib;})
-    (builtins.import ../development/cuda-modules/cuda/overrides.nix {inherit cudaVersion lib;})
+    (builtins.import ../development/cuda-modules/cuda/overrides.nix)
     # (callPackage ../development/cuda-modules/generic-builders/multiplex.nix {
     #   inherit cudaVersion flags mkVersionedPackageName;
     #   pname = "cudnn";
