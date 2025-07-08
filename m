From: "dzervas" <dzervas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: f3d: Compile error due to missing "assimp" config file
Date: Tue, 08 Jul 2025 17:41:35 +0000
Message-ID: <423543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423543
X-GitHub-Login: dzervas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

f3d is unable to compile and gives the following error:
```
error: builder for '/nix/store/g0jf42zzcylvw4470120rda5pj93z1qs-f3d-3.1.0.drv' failed with exit code 1;
       last 25 log lines:
       >   /nix/store/kxmdy46n1la6vgmzp5qgyxfb5nm3lcvp-vtk-9.2.6/lib/cmake/vtk/vtkModule.cmake:3591 (vtk_module_install_headers)
       >   vtkext/private/module/CMakeLists.txt:119 (vtk_module_add_module)
       > This warning is for project developers.  Use -Wno-dev to suppress it.
       > 
       > CMake Warning (dev) at /nix/store/kxmdy46n1la6vgmzp5qgyxfb5nm3lcvp-vtk-9.2.6/lib/cmake/vtk/vtkModule.cmake:4077 (cmake_parse_arguments):
       >   The SUBDIR keyword was followed by an empty string or no value at all.
       >   Policy CMP0174 is not set, so cmake_parse_arguments() will unset the
       >   _vtk_install_headers_SUBDIR variable rather than setting it to an empty
       >   string.
       > Call Stack (most recent call first):
       >   /nix/store/kxmdy46n1la6vgmzp5qgyxfb5nm3lcvp-vtk-9.2.6/lib/cmake/vtk/vtkModule.cmake:3591 (vtk_module_install_headers)
       >   plugins/native/module/CMakeLists.txt:11 (vtk_module_add_module)
       > This warning is for project developers.  Use -Wno-dev to suppress it.
       > 
       > CMake Error at plugins/assimp/CMakeLists.txt:14 (find_package):
       >   Could not find a configuration file for package "assimp" that is compatible
       >   with requested version "5.4.0".
       >
       >   The following configuration files were considered but not accepted:
       >
       >     /nix/store/gignikzg4s5gmvhdvwj1wqg0w753w23v-assimp-6.0.2-dev/lib/cmake/assimp-6.0/assimpConfig.cmake, version: 6.0.2
       >
       >
       > 
```
### Steps to reproduce

try to install or otherwise use the `pkgs.f3d` package

### Expected behaviour

f3d to compile successfuly

### Screenshots

_No response_

### Relevant log output
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/kgnmf9aqxj8fcyczdw3rb5djdmca30wg-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/xsgfafamcfbjb66mcryf6xsaayyak83k-add-missing-include.patch
patching file plugins/native/module/vtkF3DQuakeMDLImporter.h
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/r9ksyjd0gj4rzx0319b83d1l7prwxx78-f3d-3.1.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/r9ksyjd0gj4rzx0319b83d1l7prwxx78-f3d-3.1.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/r9ksyjd0gj4rzx0319b83d1l7prwxx78-f3d-3.1.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/r9ksyjd0gj4rzx0319b83d1l7prwxx78-f3d-3.1.0/share/doc/F3D -DCMAKE_INSTALL_INFODIR=/nix/store/r9ksyjd0gj4rzx0319b83d1l7prwxx78-f3d-3.1.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/smdkgjjk381j900hjvyx1h3w1gsl99z0-f3d-3.1.0-man/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/r9ksyjd0gj4rzx0319b83d1l7prwxx78-f3d-3.1.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/r9ksyjd0gj4rzx0319b83d1l7prwxx78-f3d-3.1.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/r9ksyjd0gj4rzx0319b83d1l7prwxx78-f3d-3.1.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/r9ksyjd0gj4rzx0319b83d1l7prwxx78-f3d-3.1.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/7m1yk2z3hhsh8wwrcwi1sdvng3b9pqch-binutils-wrapper-2.44/bin/strip -DCMAKE_RANLIB=/nix/store/7m1yk2z3hhsh8wwrcwi1sdvng3b9pqch-binutils-wrapper-2.44/bin/ranlib -DCMAKE_AR=/nix/store/7m1yk2z3hhsh8wwrcwi1sdvng3b9pqch-binutils-wrapper-2.44/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/r9ksyjd0gj4rzx0319b83d1l7prwxx78-f3d-3.1.0 -DCMAKE_INSTALL_LIBDIR=lib -DCMAKE_INSTALL_INCLUDEDIR=include -DCMAKE_INSTALL_BINDIR=bin -DF3D_MODULE_EXTERNAL_RENDERING=ON -DF3D_PLUGIN_BUILD_ASSIMP=ON -DF3D_PLUGIN_BUILD_OCCT=ON -DF3D_LINUX_GENERATE_MAN=ON -DF3D_PLUGIN_BUILD_USD=ON
-- The C compiler identification is GNU 14.3.0
-- The CXX compiler identification is GNU 14.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/pbqah1qk4b5y14fqinr1h8zvhqy71v81-gcc-wrapper-14.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/pbqah1qk4b5y14fqinr1h8zvhqy71v81-gcc-wrapper-14.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Could not use git to determine source version, using version 3.1.0
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Found OpenGL: /nix/store/3cic5m22knb2y20fb90y0l0r8sw41mdk-libglvnd-1.7.0/lib/libOpenGL.so  found components: OpenGL GLX
-- Found X11: /nix/store/h2lzzms7vnqv9rv11wynjjd5sfnk0ijx-xorgproto-2024.1/include
-- Looking for XOpenDisplay in /nix/store/26c0x3gh2g5dpczvjxgjzn0mc22zxpjz-libX11-1.8.12/lib/libX11.so
-- Looking for XOpenDisplay in /nix/store/26c0x3gh2g5dpczvjxgjzn0mc22zxpjz-libX11-1.8.12/lib/libX11.so - found
-- Looking for gethostbyname
-- Looking for gethostbyname - found
-- Looking for connect
-- Looking for connect - found
-- Looking for remove
-- Looking for remove - found
-- Looking for shmat
-- Looking for shmat - found
-- Looking for IceConnectionNumber in ICE
-- Looking for IceConnectionNumber in ICE - found
-- VTK 9.2.6 found
[33mCMake Warning (dev) at /nix/store/kxmdy46n1la6vgmzp5qgyxfb5nm3lcvp-vtk-9.2.6/lib/cmake/vtk/vtkModule.cmake:4077 (cmake_parse_arguments):
  The SUBDIR keyword was followed by an empty string or no value at all.
  Policy CMP0174 is not set, so cmake_parse_arguments() will unset the
  _vtk_install_headers_SUBDIR variable rather than setting it to an empty
  string.
Call Stack (most recent call first):
  /nix/store/kxmdy46n1la6vgmzp5qgyxfb5nm3lcvp-vtk-9.2.6/lib/cmake/vtk/vtkModule.cmake:3591 (vtk_module_install_headers)
  vtkext/public/module/CMakeLists.txt:31 (vtk_module_add_module)
This warning is for project developers.  Use -Wno-dev to suppress it.
[0m
-- Performing Test COMPILER_HAS_HIDDEN_VISIBILITY
-- Performing Test COMPILER_HAS_HIDDEN_VISIBILITY - Success
-- Performing Test COMPILER_HAS_HIDDEN_INLINE_VISIBILITY
-- Performing Test COMPILER_HAS_HIDDEN_INLINE_VISIBILITY - Success
-- Performing Test COMPILER_HAS_DEPRECATED_ATTR
-- Performing Test COMPILER_HAS_DEPRECATED_ATTR - Success
[33mCMake Warning (dev) at /nix/store/kxmdy46n1la6vgmzp5qgyxfb5nm3lcvp-vtk-9.2.6/lib/cmake/vtk/vtkModule.cmake:4077 (cmake_parse_arguments):
  The SUBDIR keyword was followed by an empty string or no value at all.
  Policy CMP0174 is not set, so cmake_parse_arguments() will unset the
  _vtk_install_headers_SUBDIR variable rather than setting it to an empty
  string.
Call Stack (most recent call first):
  /nix/store/kxmdy46n1la6vgmzp5qgyxfb5nm3lcvp-vtk-9.2.6/lib/cmake/vtk/vtkModule.cmake:3591 (vtk_module_install_headers)
  vtkext/private/module/CMakeLists.txt:119 (vtk_module_add_module)
This warning is for project developers.  Use -Wno-dev to suppress it.
[0m
[33mCMake Warning (dev) at /nix/store/kxmdy46n1la6vgmzp5qgyxfb5nm3lcvp-vtk-9.2.6/lib/cmake/vtk/vtkModule.cmake:4077 (cmake_parse_arguments):
  The SUBDIR keyword was followed by an empty string or no value at all.
  Policy CMP0174 is not set, so cmake_parse_arguments() will unset the
  _vtk_install_headers_SUBDIR variable rather than setting it to an empty
  string.
Call Stack (most recent call first):
  /nix/store/kxmdy46n1la6vgmzp5qgyxfb5nm3lcvp-vtk-9.2.6/lib/cmake/vtk/vtkModule.cmake:3591 (vtk_module_install_headers)
  plugins/native/module/CMakeLists.txt:11 (vtk_module_add_module)
This warning is for project developers.  Use -Wno-dev to suppress it.
[0m
[31mCMake Error at plugins/assimp/CMakeLists.txt:14 (find_package):
  Could not find a configuration file for package "assimp" that is compatible
  with requested version "5.4.0".

  The following configuration files were considered but not accepted:

    /nix/store/gignikzg4s5gmvhdvwj1wqg0w753w23v-assimp-6.0.2-dev/lib/cmake/assimp-6.0/assimpConfig.cmake, version: 6.0.2


[0m
-- Configuring incomplete, errors occurred!
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.35, NixOS, 25.11 (Xantusia), 25.11.20250706.1fd8bad`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/i5zbq5by44gz4w1v0kwdcv2d8vacqhd1-source`

### Notify maintainers

@bcdarwin @pbsds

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
GitHub: https://github.com/NixOS/nixpkgs/issues/423543
