From: "K4rlosReyes" <K4rlosReyes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python312Packages.lightgbm: failed to build
Date: Wed, 29 Jan 2025 14:21:43 +0000
Message-ID: <377755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377755
X-GitHub-Login: K4rlosReyes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Hi,
 
I'm trying to create a python development shell using flake and `python312Packages.lightgbm` is failing to build:

```
error: builder for '/nix/store/3gvywr8k96jldzyw7j4l8smvi8mfddh6-python3.12-lightgbm-4.5.0.drv' failed with exit code 1;
       last 25 log lines:
       >                  from /build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/core.hpp:18,
       >                  from /build/lightgbm-4.5.0/src/treelearner/gpu_tree_learner.h:33,
       >                  from /build/lightgbm-4.5.0/src/treelearner/parallel_tree_learner.h:15,
       >                  from /build/lightgbm-4.5.0/src/treelearner/voting_parallel_tree_learner.cpp:11:
       > /nix/store/v7yi3flwizyyyn8h1c69ki4m4c0h47yp-opencl-headers-2024.10.24/include/CL/cl_version.h:22:104: note: ‘#pragma message: cl_version.h: CL_TARGET_OPENCL_VERSION is not defined. Defaulting to 300 (OpenCL 3.0)’
       >    22 | #pragma message("cl_version.h: CL_TARGET_OPENCL_VERSION is not defined. Defaulting to 300 (OpenCL 3.0)")
       >       |                                                                                                        ^
       > In file included from /build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/program.hpp:35,
       >                  from /build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/kernel.hpp:24,
       >                  from /build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/memory_object.hpp:16,
       >                  from /build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/buffer.hpp:17:
       > /build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/detail/sha1.hpp: In member function ‘boost::compute::detail::sha1::operator std::string()’:
       > /build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/detail/sha1.hpp:41:26: error: cannot convert ‘unsigned int [5]’ to ‘unsigned char (&)[20]’
       >    41 |             h.get_digest(digest);
       >       |                          ^~~~~~
       >       |                          |
       >       |                          unsigned int [5]
       > In file included from /build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/detail/sha1.hpp:18:
       > include/boost/uuid/detail/sha1.hpp:179:43: note:   initializing argument 1 of ‘void boost::uuids::detail::sha1::get_digest(unsigned char (&)[20])’
       > [35/36] Building CXX object CMakeFiles/lightgbm_objs.dir/src/treelearner/serial_tree_learner.cpp.o
       > ninja: build stopped: subcommand failed.
       >
       > *** CMake build failed
       >
       > ERROR Backend subprocess exited when trying to invoke build_wheel
       For full logs, run 'nix log /nix/store/3gvywr8k96jldzyw7j4l8smvi8mfddh6-python3.12-lightgbm-4.5.0.drv'.
error: 1 dependencies of derivation '/nix/store/dhwx200i5vrqq91lvcadz1hyq9dlbhn6-python3-3.12.8-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pnflj34ci981vx1dx6xmk9mq3yc76f4y-nix-shell-env.drv' failed to build
```

Full logs below.

### Steps to reproduce

Build the following shell:

```
{
    description = "Python development env";

    inputs = {
        nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
        flake-utils.url = "github:numtide/flake-utils";
    };

    outputs = { self, nixpkgs, flake-utils }:
      flake-utils.lib.eachDefaultSystem (system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
          pythonEnv = pkgs.python3.withPackages (ps: with ps; [
            lightgbm
          ]);
        in
        {
            devShells.default = pkgs.mkShell {
                packages = [
                    pythonEnv
                ];
            };
        }
      );
}
```

### Expected behaviour

Correctly installs lightgbm

### Screenshots

_No response_

### Relevant log output

```console
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/1bfw06j9qim51sqlm6q49gsh610balmd-lightgbm-4.5.0.tar.gz
source root is lightgbm-4.5.0
setting SOURCE_DATE_EPOCH to timestamp 1667997441 of file "lightgbm-4.5.0/windows/LightGBM.vcxproj.filters"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel --config-setting=cmake.define.USE_GPU=ON
* Getting build dependencies for wheel...
* Building wheel...
2025-01-29 14:02:33,613 - scikit_build_core - INFO - RUN: /nix/store/mfrfb675a16gqchycqv16aziivn09dxa-cmake-3.31.3/bin/cmake -E capabilities
2025-01-29 14:02:33,655 - scikit_build_core - INFO - CMake version: 3.31.3
*** scikit-build-core 0.10.7 using CMake 3.31.3 (wheel)
2025-01-29 14:02:33,667 - scikit_build_core - INFO - Build directory: /build/tmp0r4sinh_/build
*** Configuring CMake...
2025-01-29 14:02:33,685 - scikit_build_core - INFO - RUN: /nix/store/sqzac7j4cazddikz1nqb7y7q9v9vcwg0-ninja-1.12.1/bin/ninja --version
2025-01-29 14:02:33,689 - scikit_build_core - INFO - Ninja version: 1.12.1
2025-01-29 14:02:33,813 - scikit_build_core - INFO - RUN: /nix/store/mfrfb675a16gqchycqv16aziivn09dxa-cmake-3.31.3/bin/cmake -S. -B/build/tmp0r4sinh_/build -DCMAKE_BUILD_TYPE:STRING=Release -C/build/tmp0r4sinh_/build/CMakeInit.txt -DCMAKE_INSTALL_PREFIX=/build/tmp0r4sinh_/wheel/platlib -DCMAKE_MAKE_PROGRAM=/nix/store/sqzac7j4cazddikz1nqb7y7q9v9vcwg0-ninja-1.12.1/bin/ninja -DUSE_GPU=ON -D__BUILD_FOR_PYTHON:BOOL=ON
loading initial cache file /build/tmp0r4sinh_/build/CMakeInit.txt
-- The C compiler identification is GNU 14.2.1
-- The CXX compiler identification is GNU 14.2.1
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/591apldfgm1gr238rbfc8ib0y1z8ng2y-gcc-wrapper-14-20241116/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/591apldfgm1gr238rbfc8ib0y1z8ng2y-gcc-wrapper-14-20241116/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Found OpenMP_C: -fopenmp (found version "4.5")
-- Found OpenMP_CXX: -fopenmp (found version "4.5")
-- Found OpenMP: TRUE (found version "4.5")
-- Looking for CL_VERSION_3_0
-- Looking for CL_VERSION_3_0 - found
-- Found OpenCL: /nix/store/vwy479w2ch998raddbyj6vsi6d6b9820-ocl-icd-2.3.2/lib/libOpenCL.so (found version "3.0")
-- OpenCL include directory: /nix/store/v7yi3flwizyyyn8h1c69ki4m4c0h47yp-opencl-headers-2024.10.24/include
CMake Warning (dev) at CMakeLists.txt:194 (find_package):
  Policy CMP0167 is not set: The FindBoost module is removed.  Run "cmake
  --help-policy CMP0167" for policy details.  Use the cmake_policy command to
  set the policy and suppress this warning.

This warning is for project developers.  Use -Wno-dev to suppress it.

-- Found Boost: /nix/store/svz8258cvcksds5dfd4xhngiv25dyba6-boost-1.87.0-dev/lib/cmake/Boost-1.87.0/BoostConfig.cmake (found suitable version "1.87.0", minimum required is "1.56.0") found components: filesystem system
-- Performing Test MM_PREFETCH
-- Performing Test MM_PREFETCH - Success
-- Using _mm_prefetch
-- Performing Test MM_MALLOC
-- Performing Test MM_MALLOC - Success
-- Using _mm_malloc
-- Configuring done (2.0s)
-- Generating done (0.0s)
-- Build files have been written to: /build/tmp0r4sinh_/build
*** Building project with Ninja...
2025-01-29 14:02:35,830 - scikit_build_core - INFO - RUN: /nix/store/mfrfb675a16gqchycqv16aziivn09dxa-cmake-3.31.3/bin/cmake --build /build/tmp0r4sinh_/build --target _lightgbm
[24/36] Building CXX object CMakeFiles/lightgbm_objs.dir/src/treelearner/feature_parallel_tree_learner.cpp.o
FAILED: CMakeFiles/lightgbm_objs.dir/src/treelearner/feature_parallel_tree_learner.cpp.o
/nix/store/591apldfgm1gr238rbfc8ib0y1z8ng2y-gcc-wrapper-14-20241116/bin/g++ -DBOOST_ATOMIC_DYN_LINK -DBOOST_ATOMIC_NO_LIB -DBOOST_FILESYSTEM_DYN_LINK -DBOOST_FILESYSTEM_NO_LIB -DBOOST_SYSTEM_DYN_LINK -DBOOST_SYSTEM_NO_LIB -DEIGEN_DONT_PARALLELIZE -DEIGEN_MPL2_ONLY -DMM_MALLOC -DMM_PREFETCH -DUSE_GPU -DUSE_SOCKET -I/build/lightgbm-4.5.0/external_libs/eigen -I/build/lightgbm-4.5.0/external_libs/fast_double_parser/include -I/build/lightgbm-4.5.0/external_libs/fmt/include -I/build/lightgbm-4.5.0/external_libs/compute/include -I/build/lightgbm-4.5.0/include -fopenmp -pthread -Wextra -Wall -Wno-ignored-attributes -Wno-unknown-pragmas -Wno-return-type -O3 -fPIC -funroll-loops -O3 -DNDEBUG -std=gnu++11 -MD -MT CMakeFiles/lightgbm_objs.dir/src/treelearner/feature_parallel_tree_learner.cpp.o -MF CMakeFiles/lightgbm_objs.dir/src/treelearner/feature_parallel_tree_learner.cpp.o.d -o CMakeFiles/lightgbm_objs.dir/src/treelearner/feature_parallel_tree_learner.cpp.o -c /build/lightgbm-4.5.0/src/treelearner/feature_parallel_tree_learner.cpp
In file included from /nix/store/v7yi3flwizyyyn8h1c69ki4m4c0h47yp-opencl-headers-2024.10.24/include/CL/cl.h:20,
                 from /build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/cl.hpp:19,
                 from /build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/config.hpp:16,
                 from /build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/buffer.hpp:14,
                 from /build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/core.hpp:18,
                 from /build/lightgbm-4.5.0/src/treelearner/gpu_tree_learner.h:33,
                 from /build/lightgbm-4.5.0/src/treelearner/parallel_tree_learner.h:15,
                 from /build/lightgbm-4.5.0/src/treelearner/feature_parallel_tree_learner.cpp:8:
/nix/store/v7yi3flwizyyyn8h1c69ki4m4c0h47yp-opencl-headers-2024.10.24/include/CL/cl_version.h:22:104: note: ‘#pragma message: cl_version.h: CL_TARGET_OPENCL_VERSION is not defined. Defaulting to 300 (OpenCL 3.0)’
   22 | #pragma message("cl_version.h: CL_TARGET_OPENCL_VERSION is not defined. Defaulting to 300 (OpenCL 3.0)")
      |                                                                                                        ^
In file included from /build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/program.hpp:35,
                 from /build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/kernel.hpp:24,
                 from /build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/memory_object.hpp:16,
                 from /build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/buffer.hpp:17:
/build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/detail/sha1.hpp: In member function ‘boost::compute::detail::sha1::operator std::string()’:
/build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/detail/sha1.hpp:41:26: error: cannot convert ‘unsigned int [5]’ to ‘unsigned char (&)[20]’
   41 |             h.get_digest(digest);
      |                          ^~~~~~
      |                          |
      |                          unsigned int [5]
In file included from /build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/detail/sha1.hpp:18:
include/boost/uuid/detail/sha1.hpp:179:43: note:   initializing argument 1 of ‘void boost::uuids::detail::sha1::get_digest(unsigned char (&)[20])’
[25/36] Building CXX object CMakeFiles/lightgbm_objs.dir/src/treelearner/data_parallel_tree_learner.cpp.o
FAILED: CMakeFiles/lightgbm_objs.dir/src/treelearner/data_parallel_tree_learner.cpp.o
/nix/store/591apldfgm1gr238rbfc8ib0y1z8ng2y-gcc-wrapper-14-20241116/bin/g++ -DBOOST_ATOMIC_DYN_LINK -DBOOST_ATOMIC_NO_LIB -DBOOST_FILESYSTEM_DYN_LINK -DBOOST_FILESYSTEM_NO_LIB -DBOOST_SYSTEM_DYN_LINK -DBOOST_SYSTEM_NO_LIB -DEIGEN_DONT_PARALLELIZE -DEIGEN_MPL2_ONLY -DMM_MALLOC -DMM_PREFETCH -DUSE_GPU -DUSE_SOCKET -I/build/lightgbm-4.5.0/external_libs/eigen -I/build/lightgbm-4.5.0/external_libs/fast_double_parser/include -I/build/lightgbm-4.5.0/external_libs/fmt/include -I/build/lightgbm-4.5.0/external_libs/compute/include -I/build/lightgbm-4.5.0/include -fopenmp -pthread -Wextra -Wall -Wno-ignored-attributes -Wno-unknown-pragmas -Wno-return-type -O3 -fPIC -funroll-loops -O3 -DNDEBUG -std=gnu++11 -MD -MT CMakeFiles/lightgbm_objs.dir/src/treelearner/data_parallel_tree_learner.cpp.o -MF CMakeFiles/lightgbm_objs.dir/src/treelearner/data_parallel_tree_learner.cpp.o.d -o CMakeFiles/lightgbm_objs.dir/src/treelearner/data_parallel_tree_learner.cpp.o -c /build/lightgbm-4.5.0/src/treelearner/data_parallel_tree_learner.cpp
In file included from /nix/store/v7yi3flwizyyyn8h1c69ki4m4c0h47yp-opencl-headers-2024.10.24/include/CL/cl.h:20,
                 from /build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/cl.hpp:19,
                 from /build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/config.hpp:16,
                 from /build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/buffer.hpp:14,
                 from /build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/core.hpp:18,
                 from /build/lightgbm-4.5.0/src/treelearner/gpu_tree_learner.h:33,
                 from /build/lightgbm-4.5.0/src/treelearner/parallel_tree_learner.h:15,
                 from /build/lightgbm-4.5.0/src/treelearner/data_parallel_tree_learner.cpp:9:
/nix/store/v7yi3flwizyyyn8h1c69ki4m4c0h47yp-opencl-headers-2024.10.24/include/CL/cl_version.h:22:104: note: ‘#pragma message: cl_version.h: CL_TARGET_OPENCL_VERSION is not defined. Defaulting to 300 (OpenCL 3.0)’
   22 | #pragma message("cl_version.h: CL_TARGET_OPENCL_VERSION is not defined. Defaulting to 300 (OpenCL 3.0)")
      |                                                                                                        ^
In file included from /build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/program.hpp:35,
                 from /build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/kernel.hpp:24,
                 from /build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/memory_object.hpp:16,
                 from /build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/buffer.hpp:17:
/build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/detail/sha1.hpp: In member function ‘boost::compute::detail::sha1::operator std::string()’:
/build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/detail/sha1.hpp:41:26: error: cannot convert ‘unsigned int [5]’ to ‘unsigned char (&)[20]’
   41 |             h.get_digest(digest);
      |                          ^~~~~~
      |                          |
      |                          unsigned int [5]
In file included from /build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/detail/sha1.hpp:18:
include/boost/uuid/detail/sha1.hpp:179:43: note:   initializing argument 1 of ‘void boost::uuids::detail::sha1::get_digest(unsigned char (&)[20])’
[28/36] Building CXX object CMakeFiles/lightgbm_objs.dir/src/treelearner/tree_learner.cpp.o
FAILED: CMakeFiles/lightgbm_objs.dir/src/treelearner/tree_learner.cpp.o
/nix/store/591apldfgm1gr238rbfc8ib0y1z8ng2y-gcc-wrapper-14-20241116/bin/g++ -DBOOST_ATOMIC_DYN_LINK -DBOOST_ATOMIC_NO_LIB -DBOOST_FILESYSTEM_DYN_LINK -DBOOST_FILESYSTEM_NO_LIB -DBOOST_SYSTEM_DYN_LINK -DBOOST_SYSTEM_NO_LIB -DEIGEN_DONT_PARALLELIZE -DEIGEN_MPL2_ONLY -DMM_MALLOC -DMM_PREFETCH -DUSE_GPU -DUSE_SOCKET -I/build/lightgbm-4.5.0/external_libs/eigen -I/build/lightgbm-4.5.0/external_libs/fast_double_parser/include -I/build/lightgbm-4.5.0/external_libs/fmt/include -I/build/lightgbm-4.5.0/external_libs/compute/include -I/build/lightgbm-4.5.0/include -fopenmp -pthread -Wextra -Wall -Wno-ignored-attributes -Wno-unknown-pragmas -Wno-return-type -O3 -fPIC -funroll-loops -O3 -DNDEBUG -std=gnu++11 -MD -MT CMakeFiles/lightgbm_objs.dir/src/treelearner/tree_learner.cpp.o -MF CMakeFiles/lightgbm_objs.dir/src/treelearner/tree_learner.cpp.o.d -o CMakeFiles/lightgbm_objs.dir/src/treelearner/tree_learner.cpp.o -c /build/lightgbm-4.5.0/src/treelearner/tree_learner.cpp
In file included from /nix/store/v7yi3flwizyyyn8h1c69ki4m4c0h47yp-opencl-headers-2024.10.24/include/CL/cl.h:20,
                 from /build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/cl.hpp:19,
                 from /build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/config.hpp:16,
                 from /build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/buffer.hpp:14,
                 from /build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/core.hpp:18,
                 from /build/lightgbm-4.5.0/src/treelearner/gpu_tree_learner.h:33,
                 from /build/lightgbm-4.5.0/src/treelearner/tree_learner.cpp:7:
/nix/store/v7yi3flwizyyyn8h1c69ki4m4c0h47yp-opencl-headers-2024.10.24/include/CL/cl_version.h:22:104: note: ‘#pragma message: cl_version.h: CL_TARGET_OPENCL_VERSION is not defined. Defaulting to 300 (OpenCL 3.0)’
   22 | #pragma message("cl_version.h: CL_TARGET_OPENCL_VERSION is not defined. Defaulting to 300 (OpenCL 3.0)")
      |                                                                                                        ^
In file included from /build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/program.hpp:35,
                 from /build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/kernel.hpp:24,
                 from /build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/memory_object.hpp:16,
                 from /build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/buffer.hpp:17:
/build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/detail/sha1.hpp: In member function ‘boost::compute::detail::sha1::operator std::string()’:
/build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/detail/sha1.hpp:41:26: error: cannot convert ‘unsigned int [5]’ to ‘unsigned char (&)[20]’
   41 |             h.get_digest(digest);
      |                          ^~~~~~
      |                          |
      |                          unsigned int [5]
In file included from /build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/detail/sha1.hpp:18:
include/boost/uuid/detail/sha1.hpp:179:43: note:   initializing argument 1 of ‘void boost::uuids::detail::sha1::get_digest(unsigned char (&)[20])’
[29/36] Building CXX object CMakeFiles/lightgbm_objs.dir/src/treelearner/gpu_tree_learner.cpp.o
FAILED: CMakeFiles/lightgbm_objs.dir/src/treelearner/gpu_tree_learner.cpp.o
/nix/store/591apldfgm1gr238rbfc8ib0y1z8ng2y-gcc-wrapper-14-20241116/bin/g++ -DBOOST_ATOMIC_DYN_LINK -DBOOST_ATOMIC_NO_LIB -DBOOST_FILESYSTEM_DYN_LINK -DBOOST_FILESYSTEM_NO_LIB -DBOOST_SYSTEM_DYN_LINK -DBOOST_SYSTEM_NO_LIB -DEIGEN_DONT_PARALLELIZE -DEIGEN_MPL2_ONLY -DMM_MALLOC -DMM_PREFETCH -DUSE_GPU -DUSE_SOCKET -I/build/lightgbm-4.5.0/external_libs/eigen -I/build/lightgbm-4.5.0/external_libs/fast_double_parser/include -I/build/lightgbm-4.5.0/external_libs/fmt/include -I/build/lightgbm-4.5.0/external_libs/compute/include -I/build/lightgbm-4.5.0/include -fopenmp -pthread -Wextra -Wall -Wno-ignored-attributes -Wno-unknown-pragmas -Wno-return-type -O3 -fPIC -funroll-loops -O3 -DNDEBUG -std=gnu++11 -MD -MT CMakeFiles/lightgbm_objs.dir/src/treelearner/gpu_tree_learner.cpp.o -MF CMakeFiles/lightgbm_objs.dir/src/treelearner/gpu_tree_learner.cpp.o.d -o CMakeFiles/lightgbm_objs.dir/src/treelearner/gpu_tree_learner.cpp.o -c /build/lightgbm-4.5.0/src/treelearner/gpu_tree_learner.cpp
In file included from /nix/store/v7yi3flwizyyyn8h1c69ki4m4c0h47yp-opencl-headers-2024.10.24/include/CL/cl.h:20,
                 from /build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/cl.hpp:19,
                 from /build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/config.hpp:16,
                 from /build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/buffer.hpp:14,
                 from /build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/core.hpp:18,
                 from /build/lightgbm-4.5.0/src/treelearner/gpu_tree_learner.h:33,
                 from /build/lightgbm-4.5.0/src/treelearner/gpu_tree_learner.cpp:7:
/nix/store/v7yi3flwizyyyn8h1c69ki4m4c0h47yp-opencl-headers-2024.10.24/include/CL/cl_version.h:22:104: note: ‘#pragma message: cl_version.h: CL_TARGET_OPENCL_VERSION is not defined. Defaulting to 300 (OpenCL 3.0)’
   22 | #pragma message("cl_version.h: CL_TARGET_OPENCL_VERSION is not defined. Defaulting to 300 (OpenCL 3.0)")
      |                                                                                                        ^
In file included from /build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/program.hpp:35,
                 from /build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/kernel.hpp:24,
                 from /build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/memory_object.hpp:16,
                 from /build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/buffer.hpp:17:
/build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/detail/sha1.hpp: In member function ‘boost::compute::detail::sha1::operator std::string()’:
/build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/detail/sha1.hpp:41:26: error: cannot convert ‘unsigned int [5]’ to ‘unsigned char (&)[20]’
   41 |             h.get_digest(digest);
      |                          ^~~~~~
      |                          |
      |                          unsigned int [5]
In file included from /build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/detail/sha1.hpp:18:
include/boost/uuid/detail/sha1.hpp:179:43: note:   initializing argument 1 of ‘void boost::uuids::detail::sha1::get_digest(unsigned char (&)[20])’
[30/36] Building CXX object CMakeFiles/lightgbm_objs.dir/src/treelearner/voting_parallel_tree_learner.cpp.o
FAILED: CMakeFiles/lightgbm_objs.dir/src/treelearner/voting_parallel_tree_learner.cpp.o
/nix/store/591apldfgm1gr238rbfc8ib0y1z8ng2y-gcc-wrapper-14-20241116/bin/g++ -DBOOST_ATOMIC_DYN_LINK -DBOOST_ATOMIC_NO_LIB -DBOOST_FILESYSTEM_DYN_LINK -DBOOST_FILESYSTEM_NO_LIB -DBOOST_SYSTEM_DYN_LINK -DBOOST_SYSTEM_NO_LIB -DEIGEN_DONT_PARALLELIZE -DEIGEN_MPL2_ONLY -DMM_MALLOC -DMM_PREFETCH -DUSE_GPU -DUSE_SOCKET -I/build/lightgbm-4.5.0/external_libs/eigen -I/build/lightgbm-4.5.0/external_libs/fast_double_parser/include -I/build/lightgbm-4.5.0/external_libs/fmt/include -I/build/lightgbm-4.5.0/external_libs/compute/include -I/build/lightgbm-4.5.0/include -fopenmp -pthread -Wextra -Wall -Wno-ignored-attributes -Wno-unknown-pragmas -Wno-return-type -O3 -fPIC -funroll-loops -O3 -DNDEBUG -std=gnu++11 -MD -MT CMakeFiles/lightgbm_objs.dir/src/treelearner/voting_parallel_tree_learner.cpp.o -MF CMakeFiles/lightgbm_objs.dir/src/treelearner/voting_parallel_tree_learner.cpp.o.d -o CMakeFiles/lightgbm_objs.dir/src/treelearner/voting_parallel_tree_learner.cpp.o -c /build/lightgbm-4.5.0/src/treelearner/voting_parallel_tree_learner.cpp
In file included from /nix/store/v7yi3flwizyyyn8h1c69ki4m4c0h47yp-opencl-headers-2024.10.24/include/CL/cl.h:20,
                 from /build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/cl.hpp:19,
                 from /build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/config.hpp:16,
                 from /build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/buffer.hpp:14,
                 from /build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/core.hpp:18,
                 from /build/lightgbm-4.5.0/src/treelearner/gpu_tree_learner.h:33,
                 from /build/lightgbm-4.5.0/src/treelearner/parallel_tree_learner.h:15,
                 from /build/lightgbm-4.5.0/src/treelearner/voting_parallel_tree_learner.cpp:11:
/nix/store/v7yi3flwizyyyn8h1c69ki4m4c0h47yp-opencl-headers-2024.10.24/include/CL/cl_version.h:22:104: note: ‘#pragma message: cl_version.h: CL_TARGET_OPENCL_VERSION is not defined. Defaulting to 300 (OpenCL 3.0)’
   22 | #pragma message("cl_version.h: CL_TARGET_OPENCL_VERSION is not defined. Defaulting to 300 (OpenCL 3.0)")
      |                                                                                                        ^
In file included from /build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/program.hpp:35,
                 from /build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/kernel.hpp:24,
                 from /build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/memory_object.hpp:16,
                 from /build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/buffer.hpp:17:
/build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/detail/sha1.hpp: In member function ‘boost::compute::detail::sha1::operator std::string()’:
/build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/detail/sha1.hpp:41:26: error: cannot convert ‘unsigned int [5]’ to ‘unsigned char (&)[20]’
   41 |             h.get_digest(digest);
      |                          ^~~~~~
      |                          |
      |                          unsigned int [5]
In file included from /build/lightgbm-4.5.0/external_libs/compute/include/boost/compute/detail/sha1.hpp:18:
include/boost/uuid/detail/sha1.hpp:179:43: note:   initializing argument 1 of ‘void boost::uuids::detail::sha1::get_digest(unsigned char (&)[20])’
[35/36] Building CXX object CMakeFiles/lightgbm_objs.dir/src/treelearner/serial_tree_learner.cpp.o
ninja: build stopped: subcommand failed.

*** CMake build failed

ERROR Backend subprocess exited when trying to invoke build_wheel
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.11, NixOS, 25.05 (Warbler), 25.05.20250126.852ff1d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/wshnc0kqk1qz7iffb1yqri8a5cy6v7w5-source`

### Notify maintainers


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/377755
