From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.hoomd-blue
Date: Tue, 04 Jun 2024 22:00:01 +0000
Message-ID: <317307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317307
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
```console
nix build -L .#python311Packages.hoomd-blue
```
Or, for the `distutils` failure with Python 3.12:
```console
nix build -L .#python312Packages.hoomd-blue
```
### Build log

 python311Packages.hoomd-blue
```console
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/qxihqm9d06yzxfsqkhgp6z3izv3szhfs-hoomd-blue
source root is hoomd-blue
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/jzdkc66gc8dbdxlimrmi3h3fzcvf0k9d-hoomd-blue-2.3.4/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/jzdkc66gc8dbdxlimrmi3h3fzcvf0k9d-hoomd-blue-2.3.4/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/jzdkc66gc8dbdxlimrmi3h3fzcvf0k9d-hoomd-blue-2.3.4/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/jzdkc66gc8dbdxlimrmi3h3fzcvf0k9d-hoomd-blue-2.3.4/share/doc/HOOMD -DCMAKE_INSTALL_INFODIR=/nix/store/jzdkc66gc8dbdxlimrmi3h3fzcvf0k9d-hoomd-blue-2.3.4/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/jzdkc66gc8dbdxlimrmi3h3fzcvf0k9d-hoomd-blue-2.3.4/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/jzdkc66gc8dbdxlimrmi3h3fzcvf0k9d-hoomd-blue-2.3.4/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/jzdkc66gc8dbdxlimrmi3h3fzcvf0k9d-hoomd-blue-2.3.4/include -DCMAKE_INSTALL_SBINDIR=/nix/store/jzdkc66gc8dbdxlimrmi3h3fzcvf0k9d-hoomd-blue-2.3.4/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/jzdkc66gc8dbdxlimrmi3h3fzcvf0k9d-hoomd-blue-2.3.4/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/jzdkc66gc8dbdxlimrmi3h3fzcvf0k9d-hoomd-blue-2.3.4/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/9bv7dcvmfcjnmg5mnqwqlq2wxfn8d7yi-gcc-wrapper-13.2.0/bin/strip -DCMAKE_RANLIB=/nix/store/9bv7dcvmfcjnmg5mnqwqlq2wxfn8d7yi-gcc-wrapper-13.2.0/bin/ranlib -DCMAKE_AR=/nix/store/9bv7dcvmfcjnmg5mnqwqlq2wxfn8d7yi-gcc-wrapper-13.2.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DENABLE_MPI=ON -DBUILD_CGCMM=ON -DBUILD_DEPRECIATED=ON -DBUILD_HPMC=ON -DBUILD_MD=ON -DBUILD_METAL=ON -DCMAKE_INSTALL_PREFIX=/nix/store/jzdkc66gc8dbdxlimrmi3h3fzcvf0k9d-hoomd-blue-2.3.4/lib/python3.11/site-packages 
CMake Deprecation Warning at CMakeLists.txt:1 (CMAKE_MINIMUM_REQUIRED):
  Compatibility with CMake < 3.5 will be removed from a future version of
  CMake.

  Update the VERSION argument <min> value or use a ...<max> suffix to tell
  CMake that the project does not need compatibility with older versions.


-- The C compiler identification is GNU 13.2.0
-- The CXX compiler identification is GNU 13.2.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/9bv7dcvmfcjnmg5mnqwqlq2wxfn8d7yi-gcc-wrapper-13.2.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/9bv7dcvmfcjnmg5mnqwqlq2wxfn8d7yi-gcc-wrapper-13.2.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Configuring HOOMD 2.3.4
-- UPDATE_SUBMODULES is set, but cmake cannot automatically update the submodules. The source directory is not a git clone or the git executable is not available.
-- Found MPI_C: /nix/store/4w62hmcy60g2lgri4kc52fibzvf9mg5f-openmpi-4.1.6/lib/libmpi.so (found version "3.1")
-- Found MPI_CXX: /nix/store/4w62hmcy60g2lgri4kc52fibzvf9mg5f-openmpi-4.1.6/lib/libmpi_cxx.so (found version "3.1")
-- Found MPI: TRUE (found version "3.1")
CMake Deprecation Warning at hoomd/extern/pybind/tools/pybind11Tools.cmake:8 (cmake_minimum_required):
  Compatibility with CMake < 3.5 will be removed from a future version of
  CMake.

  Update the VERSION argument <min> value or use a ...<max> suffix to tell
  CMake that the project does not need compatibility with older versions.
Call Stack (most recent call first):
  CMake/hoomd/HOOMDPythonSetup.cmake:16 (include)
  CMakeLists.txt:50 (include)


CMake Warning (dev) at hoomd/extern/pybind/tools/FindPythonLibsNew.cmake:60 (find_package):
  Policy CMP0148 is not set: The FindPythonInterp and FindPythonLibs modules
  are removed.  Run "cmake --help-policy CMP0148" for policy details.  Use
  the cmake_policy command to set the policy and suppress this warning.

Call Stack (most recent call first):
  hoomd/extern/pybind/tools/pybind11Tools.cmake:16 (find_package)
  CMake/hoomd/HOOMDPythonSetup.cmake:16 (include)
  CMakeLists.txt:50 (include)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Found PythonInterp: /nix/store/7hnr99nxrd2aw6lghybqdmkckq60j6l9-python3-3.11.9/bin/python (found version "3.11.9")
-- Found PythonLibs: /nix/store/7hnr99nxrd2aw6lghybqdmkckq60j6l9-python3-3.11.9/lib/libpython3.11.so
CMake Warning (dev) at CMake_src_setup.cmake:12 (exec_program):
  Policy CMP0153 is not set: The exec_program command should not be called.
  Run "cmake --help-policy CMP0153" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.

  Use execute_process() instead.
Call Stack (most recent call first):
  CMakeLists.txt:62 (include)
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Deprecation Warning at hoomd/extern/libgetar/CMakeLists.txt:2 (CMAKE_MINIMUM_REQUIRED):
  Compatibility with CMake < 3.5 will be removed from a future version of
  CMake.

  Update the VERSION argument <min> value or use a ...<max> suffix to tell
  CMake that the project does not need compatibility with older versions.


-- Could NOT find PkgConfig (missing: PKG_CONFIG_EXECUTABLE) 
-- Could NOT find MKL (missing: MKL_LIBRARIES MKL_INCLUDE_DIR) 
-- Multi-threaded library not found, looking for single-threaded
-- Could NOT find ACML (missing: ACML_INCLUDES ACML_LIBRARIES) 
-- No CPU FFT library found, falling back on SLOW internal radix-2 FFT
-- Configuring done (4.7s)
-- Generating done (0.1s)
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_DEPRECIATED
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_INSTALL_BINDIR
    CMAKE_INSTALL_DOCDIR
    CMAKE_INSTALL_INCLUDEDIR
    CMAKE_INSTALL_INFODIR
    CMAKE_INSTALL_LIBDIR
    CMAKE_INSTALL_LIBEXECDIR
    CMAKE_INSTALL_LOCALEDIR
    CMAKE_INSTALL_MANDIR
    CMAKE_INSTALL_OLDINCLUDEDIR
    CMAKE_INSTALL_SBINDIR


-- Build files have been written to: /build/hoomd-blue/build
cmake: enabled parallel building
cmake: enabled parallel installing
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
build flags: -j32 SHELL=/nix/store/306znyj77fv49kwnkpxmb0j2znqpa8bj-bash-5.2p26/bin/bash
[  0%] Copy hoomd/CMake/hoomd/HOOMDCFlagsSetup.cmake
[  1%] Copy hoomd/CMake/git/FindGit.cmake
[  2%] Copy hoomd/md/bond.py
[  2%] Copy hoomd/hpmc/__init__.py
[  2%] Copy hoomd/CMake/git/GetGitRevisionDescription.cmake
[  3%] Copy hoomd/__init__.py
[  3%] Copy hoomd/hpmc/analyze.py
[  3%] Copy hoomd/md/charge.py
[  3%] Copy hoomd/analyze.py
[  4%] Copy hoomd/CMake/hoomd/HOOMDCUDASetup.cmake
[  4%] Copy hoomd/md/angle.py
[  4%] Copy hoomd/md/__init__.py
[  4%] Copy hoomd/deprecated/__init__.py
[  4%] Copy hoomd/CMake/hoomd/HOOMDCommonLibsSetup.cmake
[  5%] Copy hoomd/hpmc/compute.py
[  5%] Copy hoomd/hpmc/data.py
[  6%] Copy hoomd/hpmc/field.py
[  7%] Copy hoomd/cgcmm/__init__.py
[  8%] Building CXX object hoomd/CMakeFiles/quickhull.dir/extern/quickhull/QuickHull.cpp.o
[  9%] Copy hoomd/deprecated/analyze.py
[ 10%] Copy hoomd/md/constrain.py
[ 11%] Copy hoomd/mpcd/__init__.py
[ 11%] Copy hoomd/benchmark.py
[ 11%] Copy hoomd/hpmc/integrate.py
[ 11%] Copy hoomd/md/dihedral.py
[ 12%] Copy hoomd/CMake/hoomd/HOOMDMPISetup.cmake
[ 12%] Copy hoomd/metal/__init__.py
[ 12%] Copy hoomd/cgcmm/angle.py
[ 13%] Copy hoomd/dem/__init__.py
[ 14%] Copy hoomd/example_plugin/__init__.py
[ 14%] Copy hoomd/deprecated/dump.py
[ 14%] Copy hoomd/metal/pair.py
[ 14%] Copy hoomd/mpcd/collide.py
[ 14%] Copy hoomd/CMake/hoomd/HOOMDMacros.cmake
[ 14%] Copy hoomd/cgcmm/pair.py
[ 14%] Copy hoomd/mpcd/data.py
[ 14%] Copy hoomd/deprecated/init.py
[ 15%] Copy hoomd/CMake/hoomd/HOOMDOSSpecificSetup.cmake
[ 15%] Copy hoomd/example_plugin/update.py
[ 15%] Copy hoomd/hpmc/update.py
[ 16%] Copy hoomd/cite.py
[ 16%] Copy hoomd/md/external.py
[ 17%] Copy hoomd/md/force.py
[ 17%] Copy hoomd/md/improper.py
[ 17%] Copy hoomd/comm.py
[ 17%] Copy hoomd/CMake/hoomd/HOOMDNumpySetup.cmake
[ 17%] Copy hoomd/dem/params.py
[ 20%] Copy hoomd/mpcd/init.py
[ 20%] Copy hoomd/hpmc/util.py
[ 20%] Copy hoomd/dem/pair.py
[ 21%] Copy hoomd/compute.py
[ 21%] Copy hoomd/data.py
[ 21%] Copy hoomd/CMake/hoomd/HOOMDPythonSetup.cmake
[ 21%] Copy hoomd/context.py
[ 21%] Built target copy_cgcmm
[ 22%] Copy hoomd/dem/utils.py
[ 23%] Copy hoomd/md/integrate.py
[ 23%] Copy hoomd/mpcd/stream.py
[ 23%] Copy hoomd/md/nlist.py
[ 23%] Copy hoomd/CMake/libgetar/Findlibgetar.cmake
[ 23%] Copy hoomd/md/pair.py
[ 24%] Copy hoomd/CMake/hoomd/test.cc
[ 25%] Copy hoomd/mpcd/update.py
[ 25%] Copy hoomd/CMake/thrust/FindThrust.cmake
[ 25%] Built target copy_metal
[ 26%] Copy hoomd/CMake_build_options.cmake
[ 27%] Copy hoomd/md/special_pair.py
[ 27%] Built target copy_deprecated
[ 27%] Copy hoomd/CMake_install_options.cmake
[ 29%] Copy hoomd/CMake_preprocessor_flags.cmake
[ 29%] Copy hoomd/md/wall.py
[ 29%] Built target copy_hpmc
[ 29%] Copy hoomd/integrate.py
[ 29%] Copy hoomd/md/update.py
[ 30%] Built target copy_example_plugin
[ 29%] Copy hoomd/group.py
[ 30%] Copy hoomd/dump.py
[ 30%] Built target copy_dem
[ 31%] Copy hoomd/lattice.py
[ 32%] Copy hoomd/init.py
[ 32%] Copy hoomd/CMake_src_setup.cmake
[ 32%] Copy hoomd/hdf5.py
[ 32%] Copy hoomd/option.py
[ 32%] Copy hoomd/meta.py
[ 32%] Built target copy_mpcd
[ 32%] Copy hoomd/CMake_version_options.cmake
[ 32%] Built target copy_md
[ 32%] Built target copy_cmake
[ 33%] Copy hoomd/variant.py
[ 34%] Copy hoomd/update.py
[ 34%] Copy hoomd/util.py
[ 34%] Built target copy_hoomd
In file included from /build/hoomd-blue/hoomd/extern/quickhull/QuickHull.hpp:17,
                 from /build/hoomd-blue/hoomd/extern/quickhull/QuickHull.cpp:1:
/build/hoomd-blue/hoomd/extern/quickhull/Structs/Mesh.hpp:50:30: error: 'uint8_t' in namespace 'std' does not name a type; did you mean 'wint_t'?
   50 |                         std::uint8_t m_isVisibleFaceOnCurrentIteration : 1;
      |                              ^~~~~~~
      |                              wint_t
/build/hoomd-blue/hoomd/extern/quickhull/Structs/Mesh.hpp:51:30: error: 'uint8_t' in namespace 'std' does not name a type; did you mean 'wint_t'?
   51 |                         std::uint8_t m_inFaceStack : 1;
      |                              ^~~~~~~
      |                              wint_t
/build/hoomd-blue/hoomd/extern/quickhull/Structs/Mesh.hpp:52:30: error: 'uint8_t' in namespace 'std' does not name a type; did you mean 'wint_t'?
   52 |                         std::uint8_t m_horizonEdgesOnCurrentIteration : 3; // Bit for each half edge assigned to this face, each being 0 or 1 depending on whether the edge belongs to horizon edge
      |                              ^~~~~~~
      |                              wint_t
/build/hoomd-blue/hoomd/extern/quickhull/Structs/Mesh.hpp: In constructor 'quickhull::MeshBuilder<T>::Face::Face()':
/build/hoomd-blue/hoomd/extern/quickhull/Structs/Mesh.hpp:60:42: error: class 'quickhull::MeshBuilder<T>::Face' does not have any field named 'm_isVisibleFaceOnCurrentIteration'
   60 |                                          m_isVisibleFaceOnCurrentIteration(0),
      |                                          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/hoomd-blue/hoomd/extern/quickhull/Structs/Mesh.hpp:61:42: error: class 'quickhull::MeshBuilder<T>::Face' does not have any field named 'm_inFaceStack'
   61 |                                          m_inFaceStack(0),
      |                                          ^~~~~~~~~~~~~
/build/hoomd-blue/hoomd/extern/quickhull/Structs/Mesh.hpp:62:42: error: class 'quickhull::MeshBuilder<T>::Face' does not have any field named 'm_horizonEdgesOnCurrentIteration'
   62 |                                          m_horizonEdgesOnCurrentIteration(0)
      |                                          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/hoomd-blue/hoomd/extern/quickhull/QuickHull.cpp: In member function 'void quickhull::QuickHull<FloatType>::createConvexHalfEdgeMesh()':
/build/hoomd-blue/hoomd/extern/quickhull/QuickHull.cpp:172:44: error: 'int8_t' in namespace 'std' does not name a type; did you mean 'wint_t'?
  172 |                                 const std::int8_t ind = (halfEdges[0]==faceData.m_enteredFromHalfEdge) ? 0 : (halfEdges[1]==faceData.m_enteredFromHalfEdge ? 1 : 2);
      |                                            ^~~~~~
      |                                            wint_t
/build/hoomd-blue/hoomd/extern/quickhull/QuickHull.cpp:173:147: error: 'ind' was not declared in this scope; did you mean 'int'?
  173 |                                 m_mesh.m_faces[m_mesh.m_halfEdges[faceData.m_enteredFromHalfEdge].m_face].m_horizonEdgesOnCurrentIteration |= (1<<ind);
      |                                                                                                                                                   ^~~
      |                                                                                                                                                   int
/build/hoomd-blue/hoomd/extern/quickhull/QuickHull.hpp: In instantiation of 'std::unique_ptr<std::vector<long unsigned int> > quickhull::QuickHull<FloatType>::getIndexVectorFromPool() [with FloatType = float]':
/build/hoomd-blue/hoomd/extern/quickhull/QuickHull.cpp:494:17:   required from here
/build/hoomd-blue/hoomd/extern/quickhull/QuickHull.hpp:180:22: warning: moving a temporary object prevents copy elision [-Wpessimizing-move]
  180 |                 auto r = std::move(m_indexVectorPool.get());
      |                      ^
/build/hoomd-blue/hoomd/extern/quickhull/QuickHull.hpp:180:22: note: remove 'std::move' call
/build/hoomd-blue/hoomd/extern/quickhull/QuickHull.cpp: In instantiation of 'void quickhull::QuickHull<FloatType>::createConvexHalfEdgeMesh() [with FloatType = float]':
/build/hoomd-blue/hoomd/extern/quickhull/QuickHull.cpp:494:17:   required from here
/build/hoomd-blue/hoomd/extern/quickhull/QuickHull.cpp:104:35: error: 'struct quickhull::MeshBuilder<float>::Face' has no member named 'm_inFaceStack'
  104 |                                 f.m_inFaceStack = 1;
      |                                 ~~^~~~~~~~~~~~~
/build/hoomd-blue/hoomd/extern/quickhull/QuickHull.cpp:122:28: error: 'struct quickhull::MeshBuilder<float>::Face' has no member named 'm_inFaceStack'
  122 |                         tf.m_inFaceStack = 0;
      |                         ~~~^~~~~~~~~~~~~
/build/hoomd-blue/hoomd/extern/quickhull/QuickHull.cpp:145:49: error: 'struct quickhull::MeshBuilder<float>::Face' has no member named 'm_isVisibleFaceOnCurrentIteration'
  145 |                                         if (pvf.m_isVisibleFaceOnCurrentIteration) {
      |                                             ~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/hoomd-blue/hoomd/extern/quickhull/QuickHull.cpp:154:53: error: 'struct quickhull::MeshBuilder<float>::Face' has no member named 'm_isVisibleFaceOnCurrentIteration'
  154 |                                                 pvf.m_isVisibleFaceOnCurrentIteration = 1;
      |                                                 ~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/hoomd-blue/hoomd/extern/quickhull/QuickHull.cpp:155:53: error: 'struct quickhull::MeshBuilder<float>::Face' has no member named 'm_horizonEdgesOnCurrentIteration'
  155 |                                                 pvf.m_horizonEdgesOnCurrentIteration = 0;
      |                                                 ~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/hoomd-blue/hoomd/extern/quickhull/QuickHull.cpp:168:37: error: 'struct quickhull::MeshBuilder<float>::Face' has no member named 'm_isVisibleFaceOnCurrentIteration'
  168 |                                 pvf.m_isVisibleFaceOnCurrentIteration = 0;
      |                                 ~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/hoomd-blue/hoomd/extern/quickhull/QuickHull.cpp:200:59: error: 'struct quickhull::MeshBuilder<float>::Face' has no member named 'm_horizonEdgesOnCurrentIteration'
  200 |                                         if ((disabledFace.m_horizonEdgesOnCurrentIteration & (1<<j)) == 0) {
      |                                              ~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/hoomd-blue/hoomd/extern/quickhull/QuickHull.cpp:214:38: warning: moving a temporary object prevents copy elision [-Wpessimizing-move]
  214 |                                 auto t = std::move(m_mesh.disableFace(faceIndex));
      |                                      ^
/build/hoomd-blue/hoomd/extern/quickhull/QuickHull.cpp:214:38: note: remove 'std::move' call
/build/hoomd-blue/hoomd/extern/quickhull/QuickHull.cpp:286:54: error: 'struct quickhull::MeshBuilder<float>::Face' has no member named 'm_inFaceStack'
  286 |                                         if (!newFace.m_inFaceStack) {
      |                                              ~~~~~~~~^~~~~~~~~~~~~
/build/hoomd-blue/hoomd/extern/quickhull/QuickHull.cpp:288:57: error: 'struct quickhull::MeshBuilder<float>::Face' has no member named 'm_inFaceStack'
  288 |                                                 newFace.m_inFaceStack = 1;
      |                                                 ~~~~~~~~^~~~~~~~~~~~~
/build/hoomd-blue/hoomd/extern/quickhull/QuickHull.hpp: In instantiation of 'std::unique_ptr<std::vector<long unsigned int> > quickhull::QuickHull<FloatType>::getIndexVectorFromPool() [with FloatType = double]':
/build/hoomd-blue/hoomd/extern/quickhull/QuickHull.cpp:495:17:   required from here
/build/hoomd-blue/hoomd/extern/quickhull/QuickHull.hpp:180:22: warning: moving a temporary object prevents copy elision [-Wpessimizing-move]
  180 |                 auto r = std::move(m_indexVectorPool.get());
      |                      ^
/build/hoomd-blue/hoomd/extern/quickhull/QuickHull.hpp:180:22: note: remove 'std::move' call
/build/hoomd-blue/hoomd/extern/quickhull/QuickHull.cpp: In instantiation of 'void quickhull::QuickHull<FloatType>::createConvexHalfEdgeMesh() [with FloatType = double]':
/build/hoomd-blue/hoomd/extern/quickhull/QuickHull.cpp:495:17:   required from here
/build/hoomd-blue/hoomd/extern/quickhull/QuickHull.cpp:104:35: error: 'struct quickhull::MeshBuilder<double>::Face' has no member named 'm_inFaceStack'
  104 |                                 f.m_inFaceStack = 1;
      |                                 ~~^~~~~~~~~~~~~
/build/hoomd-blue/hoomd/extern/quickhull/QuickHull.cpp:122:28: error: 'struct quickhull::MeshBuilder<double>::Face' has no member named 'm_inFaceStack'
  122 |                         tf.m_inFaceStack = 0;
      |                         ~~~^~~~~~~~~~~~~
/build/hoomd-blue/hoomd/extern/quickhull/QuickHull.cpp:145:49: error: 'struct quickhull::MeshBuilder<double>::Face' has no member named 'm_isVisibleFaceOnCurrentIteration'
  145 |                                         if (pvf.m_isVisibleFaceOnCurrentIteration) {
      |                                             ~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/hoomd-blue/hoomd/extern/quickhull/QuickHull.cpp:154:53: error: 'struct quickhull::MeshBuilder<double>::Face' has no member named 'm_isVisibleFaceOnCurrentIteration'
  154 |                                                 pvf.m_isVisibleFaceOnCurrentIteration = 1;
      |                                                 ~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/hoomd-blue/hoomd/extern/quickhull/QuickHull.cpp:155:53: error: 'struct quickhull::MeshBuilder<double>::Face' has no member named 'm_horizonEdgesOnCurrentIteration'
  155 |                                                 pvf.m_horizonEdgesOnCurrentIteration = 0;
      |                                                 ~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/hoomd-blue/hoomd/extern/quickhull/QuickHull.cpp:168:37: error: 'struct quickhull::MeshBuilder<double>::Face' has no member named 'm_isVisibleFaceOnCurrentIteration'
  168 |                                 pvf.m_isVisibleFaceOnCurrentIteration = 0;
      |                                 ~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/hoomd-blue/hoomd/extern/quickhull/QuickHull.cpp:200:59: error: 'struct quickhull::MeshBuilder<double>::Face' has no member named 'm_horizonEdgesOnCurrentIteration'
  200 |                                         if ((disabledFace.m_horizonEdgesOnCurrentIteration & (1<<j)) == 0) {
      |                                              ~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/hoomd-blue/hoomd/extern/quickhull/QuickHull.cpp:214:38: warning: moving a temporary object prevents copy elision [-Wpessimizing-move]
  214 |                                 auto t = std::move(m_mesh.disableFace(faceIndex));
      |                                      ^
/build/hoomd-blue/hoomd/extern/quickhull/QuickHull.cpp:214:38: note: remove 'std::move' call
/build/hoomd-blue/hoomd/extern/quickhull/QuickHull.cpp:286:54: error: 'struct quickhull::MeshBuilder<double>::Face' has no member named 'm_inFaceStack'
  286 |                                         if (!newFace.m_inFaceStack) {
      |                                              ~~~~~~~~^~~~~~~~~~~~~
/build/hoomd-blue/hoomd/extern/quickhull/QuickHull.cpp:288:57: error: 'struct quickhull::MeshBuilder<double>::Face' has no member named 'm_inFaceStack'
  288 |                                                 newFace.m_inFaceStack = 1;
      |                                                 ~~~~~~~~^~~~~~~~~~~~~
make[2]: *** [hoomd/CMakeFiles/quickhull.dir/build.make:76: hoomd/CMakeFiles/quickhull.dir/extern/quickhull/QuickHull.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:499: hoomd/CMakeFiles/quickhull.dir/all] Error 2
make: *** [Makefile:146: all] Error 2
```
 python312Packages.hoomd-blue
```console
https://cache.nixos.org/b49q7dyb8849wcwaxs7lcr2mqqih17f6.narinfo
https://cache.nixos.org/f6amqvr3f9ywjfqja3fmifsh88qqgixy.narinfo
https://cache.nixos.org/fymycz30g54s9142g168685azqcimwf2.narinfo
https://cache.nixos.org/4w62hmcy60g2lgri4kc52fibzvf9mg5f.narinfo
https://cache.nixos.org/97kwzi43dvhcyqpcxqcd5cks3fqyzsnz.narinfo
https://cache.nixos.org/nar/0r8c3fsm43gvf39cgm78bxzhm3zj74lis72hc8rb72005h4f3qdm.nar.xz
https://cache.nixos.org/nar/1i0g9njjv9cz1y90633qbvj845j4740wml4lab16qiad96l5rq5a.nar.xz
https://cache.nixos.org/nar/0r399wzr1z3zz2hzlwy5yjak3q6qsdfm015az9z44m5lzkr95lxd.nar.xz
https://cache.nixos.org/nar/0bqsg19zjckdryww2268wrkczj2577qib349zflxgnnhh06j12dc.nar.xz
https://cache.nixos.org/nar/09nyj928yrr97ghgrdjiab6ajr0x8vd1394wlb8agibri10hlrrq.nar.xz
https://cache.nixos.org/mqfhvi0vxr72xwzc7fkzm6sd13q2hrj2.narinfo
https://cantcache.me/cuda/mqfhvi0vxr72xwzc7fkzm6sd13q2hrj2.narinfo
https://cuda-maintainers.cachix.org/mqfhvi0vxr72xwzc7fkzm6sd13q2hrj2.narinfo
@nix {"action":"setPhase","phase":"unpackPhase"}
Running phase: unpackPhase
unpacking source archive /nix/store/qxihqm9d06yzxfsqkhgp6z3izv3szhfs-hoomd-blue
source root is hoomd-blue
@nix {"action":"setPhase","phase":"patchPhase"}
Running phase: patchPhase
@nix {"action":"setPhase","phase":"updateAutotoolsGnuConfigScriptsPhase"}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {"action":"setPhase","phase":"configurePhase"}
Running phase: configurePhase
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/mqfhvi0vxr72xwzc7fkzm6sd13q2hrj2-hoomd-blue-2.3.4/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/mqfhvi0vxr72xwzc7fkzm6sd13q2hrj2-hoomd-blue-2.3.4/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/mqfhvi0vxr72xwzc7fkzm6sd13q2hrj2-hoomd-blue-2.3.4/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/mqfhvi0vxr72xwzc7fkzm6sd13q2hrj2-hoomd-blue-2.3.4/share/doc/HOOMD -DCMAKE_INSTALL_INFODIR=/nix/store/mqfhvi0vxr72xwzc7fkzm6sd13q2hrj2-hoomd-blue-2.3.4/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/mqfhvi0vxr72xwzc7fkzm6sd13q2hrj2-hoomd-blue-2.3.4/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/mqfhvi0vxr72xwzc7fkzm6sd13q2hrj2-hoomd-blue-2.3.4/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/mqfhvi0vxr72xwzc7fkzm6sd13q2hrj2-hoomd-blue-2.3.4/include -DCMAKE_INSTALL_SBINDIR=/nix/store/mqfhvi0vxr72xwzc7fkzm6sd13q2hrj2-hoomd-blue-2.3.4/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/mqfhvi0vxr72xwzc7fkzm6sd13q2hrj2-hoomd-blue-2.3.4/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/mqfhvi0vxr72xwzc7fkzm6sd13q2hrj2-hoomd-blue-2.3.4/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/9bv7dcvmfcjnmg5mnqwqlq2wxfn8d7yi-gcc-wrapper-13.2.0/bin/strip -DCMAKE_RANLIB=/nix/store/9bv7dcvmfcjnmg5mnqwqlq2wxfn8d7yi-gcc-wrapper-13.2.0/bin/ranlib -DCMAKE_AR=/nix/store/9bv7dcvmfcjnmg5mnqwqlq2wxfn8d7yi-gcc-wrapper-13.2.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DENABLE_MPI=ON -DBUILD_CGCMM=ON -DBUILD_DEPRECIATED=ON -DBUILD_HPMC=ON -DBUILD_MD=ON -DBUILD_METAL=ON -DCMAKE_INSTALL_PREFIX=/nix/store/mqfhvi0vxr72xwzc7fkzm6sd13q2hrj2-hoomd-blue-2.3.4/lib/python3.12/site-packages 
CMake Deprecation Warning at CMakeLists.txt:1 (CMAKE_MINIMUM_REQUIRED):
  Compatibility with CMake < 3.5 will be removed from a future version of
  CMake.

  Update the VERSION argument <min> value or use a ...<max> suffix to tell
  CMake that the project does not need compatibility with older versions.


-- The C compiler identification is GNU 13.2.0
-- The CXX compiler identification is GNU 13.2.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/9bv7dcvmfcjnmg5mnqwqlq2wxfn8d7yi-gcc-wrapper-13.2.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/9bv7dcvmfcjnmg5mnqwqlq2wxfn8d7yi-gcc-wrapper-13.2.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Configuring HOOMD 2.3.4
-- UPDATE_SUBMODULES is set, but cmake cannot automatically update the submodules. The source directory is not a git clone or the git executable is not available.
-- Found MPI_C: /nix/store/4w62hmcy60g2lgri4kc52fibzvf9mg5f-openmpi-4.1.6/lib/libmpi.so (found version "3.1")
-- Found MPI_CXX: /nix/store/4w62hmcy60g2lgri4kc52fibzvf9mg5f-openmpi-4.1.6/lib/libmpi_cxx.so (found version "3.1")
-- Found MPI: TRUE (found version "3.1")
CMake Deprecation Warning at hoomd/extern/pybind/tools/pybind11Tools.cmake:8 (cmake_minimum_required):
  Compatibility with CMake < 3.5 will be removed from a future version of
  CMake.

  Update the VERSION argument <min> value or use a ...<max> suffix to tell
  CMake that the project does not need compatibility with older versions.
Call Stack (most recent call first):
  CMake/hoomd/HOOMDPythonSetup.cmake:16 (include)
  CMakeLists.txt:50 (include)


CMake Warning (dev) at hoomd/extern/pybind/tools/FindPythonLibsNew.cmake:60 (find_package):
  Policy CMP0148 is not set: The FindPythonInterp and FindPythonLibs modules
  are removed.  Run "cmake --help-policy CMP0148" for policy details.  Use
  the cmake_policy command to set the policy and suppress this warning.

Call Stack (most recent call first):
  hoomd/extern/pybind/tools/pybind11Tools.cmake:16 (find_package)
  CMake/hoomd/HOOMDPythonSetup.cmake:16 (include)
  CMakeLists.txt:50 (include)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Found PythonInterp: /nix/store/c7ycrgwv039nqglbif98yggx211sdbcl-python3-3.12.3/bin/python (found version "3.12.3")
CMake Error at hoomd/extern/pybind/tools/FindPythonLibsNew.cmake:95 (message):
  Python config failure:

  Traceback (most recent call last):

    File "<string>", line 1, in <module>

  ModuleNotFoundError: No module named 'distutils'

Call Stack (most recent call first):
  hoomd/extern/pybind/tools/pybind11Tools.cmake:16 (find_package)
  CMake/hoomd/HOOMDPythonSetup.cmake:16 (include)
  CMakeLists.txt:50 (include)


-- Configuring incomplete, errors occurred!
```
### Additional context

The package has no maintainers.

According to the bitbucket (<https://bitbucket.org/glotzer/hoomd-blue>), as of September 2019 the project has moved to GitHub (<https://github.com/glotzerlab/hoomd-blue>). The newest release is 4.7.0, vs. 2.3.4 packaged here.

My suggestion is to either remove the package or find someone who does want to maintain it.

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[connorbaker@nixos-desktop:~/nixpkgs]$ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.9, NixOS, 24.05 (Uakari), 24.05.20240515.33d1e75`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.22.1`
 - nixpkgs: `/nix/store/0qd773b63yg8435w8hpm13zqz7iipcbs-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/317307
