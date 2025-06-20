From: "BlastboomStrice" <BlastboomStrice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: siril
Date: Fri, 20 Jun 2025 16:51:17 +0000
Message-ID: <418482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418482
X-GitHub-Login: BlastboomStrice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

I updated my system to the latest version:
```bash
sudo nix flake update --flake ~/.config/nixos-config/
sudo nixos-rebuild switch --flake ~/.config/nixos-config/
```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/300519383

### Relevant log output
```console
Using versionCheckHook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/s2p137n92vsvg5n1f0h33pav7ahllkiz-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configure flags: --prefix=/nix/store/nzav4p6408hb31zwfvp35bk9wbb33gdc-siril-1.2.6
The Meson build system
Version: 1.8.0
Source dir: /build/source
Build dir: /build/source/nixbld
Build type: native build
Project name: siril
Project version: 1.2.6
C compiler for the host machine: gcc (gcc 14.3.0 "gcc (GCC) 14.3.0")
C linker for the host machine: gcc ld.bfd 2.44
C++ compiler for the host machine: g++ (gcc 14.3.0 "g++ (GCC) 14.3.0")
C++ linker for the host machine: g++ ld.bfd 2.44
Host machine cpu family: x86_64
Host machine cpu: x86_64
Program git found: YES (/nix/store/rzqvhv48m3nh8g3j4k6jmz6yqy8apr95-git-2.49.0/bin/git)
Message: Cannot retrieve git version
Message: fatal: not a git repository (or any of the parent directories): .git
Message: Host os: linux
Compiler for C supports arguments -msse2: YES 
Compiler for C++ supports arguments -msse2: YES 
Message: sse2 assembly available
Compiler for C supports arguments -msse4.1: YES 
Compiler for C++ supports arguments -msse4.1: YES 
Message: sse4.1 assembly available
Found pkg-config: YES (/nix/store/h5khrpnjj3fb182sc32fx1z75w0lhksy-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency glib-2.0 found: YES 2.84.2
Run-time dependency gio-2.0 found: YES 2.84.2
Run-time dependency gio-unix-2.0 found: YES 2.84.2
Run-time dependency gtk+-3.0 found: YES 3.24.49
Run-time dependency gsl found: YES 2.8
Library m found: YES
Run-time dependency fftw3f found: YES 3.3.10
Checking if "fftw3f linked with pthreads and combined_threads" with dependency fftw3f links: NO 
Checking if "fftw3f linked with openmp" with dependency fftw3f links: YES 
Run-time dependency cfitsio found: YES 4.4.1
Run-time dependency cairo found: YES 1.18.2
Found CMake: /nix/store/dx4bdrs7mq3jfviqhszrc7l35ps9kg64-cmake-3.31.7/bin/cmake (3.31.7)
Run-time dependency kplot found: NO (tried pkgconfig and cmake)
Looking for a fallback subproject for the dependency kplot

Executing subproject kplot 

kplot| Project name: kplot
kplot| Project version: 0.1.14
kplot| C compiler for the host machine: gcc (gcc 14.3.0 "gcc (GCC) 14.3.0")
kplot| C linker for the host machine: gcc ld.bfd 2.44
kplot| C++ compiler for the host machine: g++ (gcc 14.3.0 "g++ (GCC) 14.3.0")
kplot| C++ linker for the host machine: g++ ld.bfd 2.44
kplot| Library m found: YES
kplot| Dependency cairo found: YES 1.18.2 (cached)
kplot| Checking if "reallocarray check" runs: YES
kplot| Configuring compat.h using configuration
kplot| Build targets in project: 1
kplot| NOTICE: Future-deprecated features used:
kplot| * 0.55.0: {'meson.has_exe_wrapper'}
kplot| Subproject kplot finished.

Dependency kplot from subproject subprojects/kplot found: YES 0.1.14
Run-time dependency opencv4 found: YES 4.11.0
Run-time dependency rtprocess found: YES 0.12.0
Run-time dependency htmesh found: NO (tried pkgconfig and cmake)

Executing subproject htmesh method cmake 

htmesh| Found CMake: /nix/store/dx4bdrs7mq3jfviqhszrc7l35ps9kg64-cmake-3.31.7/bin/cmake (3.31.7)

| Configuring the build directory with CMake version 3.31.7
| Running CMake with: -G Ninja -DCMAKE_INSTALL_PREFIX=/nix/store/nzav4p6408hb31zwfvp35bk9wbb33gdc-siril-1.2.6 -DCMAKE_CXX_FLAGS=-I/build/source/subprojects/htmesh -DC>
|   - build directory:          /build/source/nixbld/subprojects/htmesh/__CMake_build
|   - source directory:         /build/source/subprojects/htmesh
|   - toolchain file:           /build/source/nixbld/subprojects/htmesh/__CMake_build/CMakeMesonToolchainFile.cmake
|   - preload file:             /nix/store/qxxhbjhda3sm3v4j571vp2rzngcl5mi3-meson-1.8.0/lib/python3.13/site-packages/mesonbuild/cmake/data/preload.cmake
|   - trace args:               --trace-expand --trace-format=json-v1 --no-warn-unused-cli --trace-redirect=cmake_trace.txt
|   - disabled policy warnings: [CMP0025, CMP0047, CMP0056, CMP0060, CMP0065, CMP0066, CMP0067, CMP0082, CMP0089, CMP0102]

| CMake Warning (dev) at CMakeLists.txt:4 (project):
| cmake_minimum_required() should be called prior to this top-level project()
| call.  Please see the cmake-commands(7) manual for usage documentation of
| both commands.
| This warning is for project developers.  Use -Wno-dev to suppress it.
| Put cmake in trace mode, but with variables expanded.
| Put cmake in trace mode and sets the trace output format.
| Not searching for unused variables given on the command line.
| Put cmake in trace mode and redirect trace output to a file instead of stderr.
| Trace will be written to cmake_trace.txt

| -- The C compiler identification is GNU 14.3.0
| -- The CXX compiler identification is GNU 14.3.0
| CMake Warning (dev) at /nix/store/dx4bdrs7mq3jfviqhszrc7l35ps9kg64-cmake-3.31.7/share/cmake-3.31/Modules/CMakeFindBinUtils.cmake:225 (find_program):
| Policy CMP0126 is not set: set(CACHE) does not remove a normal variable of
| the same name.  Run "cmake --help-policy CMP0126" for policy details.  Use
| the cmake_policy command to set the policy and suppress this warning.

| For compatibility with older versions of CMake, normal variable
| "CMAKE_TAPI" will be removed from the current scope.
| Call Stack (most recent call first):
| /nix/store/dx4bdrs7mq3jfviqhszrc7l35ps9kg64-cmake-3.31.7/share/cmake-3.31/Modules/CMakeDetermineCXXCompiler.cmake:207 (include)
| CMakeLists.txt:4 (project)
| This warning is for project developers.  Use -Wno-dev to suppress it.

| -- Detecting C compiler ABI info
| -- Detecting C compiler ABI info - done
| -- Check for working C compiler: /nix/store/pbqah1qk4b5y14fqinr1h8zvhqy71v81-gcc-wrapper-14.3.0/bin/gcc - skipped
| -- Detecting C compile features
| -- Detecting C compile features - done
| -- Detecting CXX compiler ABI info
| -- Detecting CXX compiler ABI info - done
| -- Check for working CXX compiler: /nix/store/pbqah1qk4b5y14fqinr1h8zvhqy71v81-gcc-wrapper-14.3.0/bin/g++ - skipped
| -- Detecting CXX compile features
| -- Detecting CXX compile features - done
| CMake Deprecation Warning at CMakeLists.txt:5 (cmake_minimum_required):
| Compatibility with CMake < 3.10 will be removed from a future version of
| CMake.

| Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
| to tell CMake that the project requires at least <min> but has been updated
| to work with policies introduced by <max> or earlier.


| -- Looking for drand48
| -- Looking for drand48 - found
| -- Configuring done (6.3s)
| CMake Warning (dev) at CMakeLists.txt:40 (add_library):
| Policy CMP0156 is not set: De-duplicate libraries on link lines based on
| linker capabilities.  Run "cmake --help-policy CMP0156" for policy details.
| Use the cmake_policy command to set the policy and suppress this warning.

| Since the policy is not set, legacy libraries de-duplication strategy will
| be applied.
| This warning is for project developers.  Use -Wno-dev to suppress it.

| -- Generating done (0.0s)
| -- Build files have been written to: /build/source/nixbld/subprojects/htmesh/__CMake_build

htmesh| CMake configuration: SUCCEEDED
htmesh| CMake project htmesh  has 1 build targets.
htmesh| Generated Meson AST: /build/source/nixbld/subprojects/htmesh/meson.build
htmesh| Project name: htmesh
htmesh| Project version: undefined
htmesh| C compiler for the host machine: gcc (gcc 14.3.0 "gcc (GCC) 14.3.0")
htmesh| C linker for the host machine: gcc ld.bfd 2.44
htmesh| C++ compiler for the host machine: g++ (gcc 14.3.0 "g++ (GCC) 14.3.0")
htmesh| C++ linker for the host machine: g++ ld.bfd 2.44
htmesh| Build targets in project: 2
htmesh| Subproject htmesh finished.

Traceback (most recent call last):
  File "/nix/store/qxxhbjhda3sm3v4j571vp2rzngcl5mi3-meson-1.8.0/lib/python3.13/site-packages/mesonbuild/mesonmain.py", line 193, in run
    return options.run_func(options)
           ~~~~~~~~~~~~~~~~^^^^^^^^^
  File "/nix/store/qxxhbjhda3sm3v4j571vp2rzngcl5mi3-meson-1.8.0/lib/python3.13/site-packages/mesonbuild/msetup.py", line 391, in run
    app.generate()
    ~~~~~~~~~~~~^^
  File "/nix/store/qxxhbjhda3sm3v4j571vp2rzngcl5mi3-meson-1.8.0/lib/python3.13/site-packages/mesonbuild/msetup.py", line 189, in generate
    return self._generate(env, capture, vslite_ctx)
           ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/qxxhbjhda3sm3v4j571vp2rzngcl5mi3-meson-1.8.0/lib/python3.13/site-packages/mesonbuild/msetup.py", line 250, in _generate
    intr.run()
    ~~~~~~~~^^
  File "/nix/store/qxxhbjhda3sm3v4j571vp2rzngcl5mi3-meson-1.8.0/lib/python3.13/site-packages/mesonbuild/interpreter/interpreter.py", line 3044, in run
    super().run()
    ~~~~~~~~~~~^^
  File "/nix/store/qxxhbjhda3sm3v4j571vp2rzngcl5mi3-meson-1.8.0/lib/python3.13/site-packages/mesonbuild/interpreterbase/interpreterbase.py", line 178, in run
    self.evaluate_codeblock(self.ast, start=1)
    ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File "/nix/store/qxxhbjhda3sm3v4j571vp2rzngcl5mi3-meson-1.8.0/lib/python3.13/site-packages/mesonbuild/interpreterbase/interpreterbase.py", line 203, in evaluate_cod>
    raise e
  File "/nix/store/qxxhbjhda3sm3v4j571vp2rzngcl5mi3-meson-1.8.0/lib/python3.13/site-packages/mesonbuild/interpreterbase/interpreterbase.py", line 195, in evaluate_cod>
    self.evaluate_statement(cur)
    ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File "/nix/store/qxxhbjhda3sm3v4j571vp2rzngcl5mi3-meson-1.8.0/lib/python3.13/site-packages/mesonbuild/interpreterbase/interpreterbase.py", line 227, in evaluate_sta>
    return self.evaluate_if(cur)
           ~~~~~~~~~~~~~~~~^^^^^
  File "/nix/store/qxxhbjhda3sm3v4j571vp2rzngcl5mi3-meson-1.8.0/lib/python3.13/site-packages/mesonbuild/interpreterbase/interpreterbase.py", line 317, in evaluate_if
    self.evaluate_codeblock(i.block)
    ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File "/nix/store/qxxhbjhda3sm3v4j571vp2rzngcl5mi3-meson-1.8.0/lib/python3.13/site-packages/mesonbuild/interpreterbase/interpreterbase.py", line 203, in evaluate_cod>
    raise e
  File "/nix/store/qxxhbjhda3sm3v4j571vp2rzngcl5mi3-meson-1.8.0/lib/python3.13/site-packages/mesonbuild/interpreterbase/interpreterbase.py", line 195, in evaluate_cod>
    self.evaluate_statement(cur)
    ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File "/nix/store/qxxhbjhda3sm3v4j571vp2rzngcl5mi3-meson-1.8.0/lib/python3.13/site-packages/mesonbuild/interpreterbase/interpreterbase.py", line 213, in evaluate_sta>
    self.assignment(cur)
    ~~~~~~~~~~~~~~~^^^^^
  File "/nix/store/qxxhbjhda3sm3v4j571vp2rzngcl5mi3-meson-1.8.0/lib/python3.13/site-packages/mesonbuild/interpreterbase/interpreterbase.py", line 650, in assignment
    value = self.evaluate_statement(node.value)
  File "/nix/store/qxxhbjhda3sm3v4j571vp2rzngcl5mi3-meson-1.8.0/lib/python3.13/site-packages/mesonbuild/interpreterbase/interpreterbase.py", line 215, in evaluate_sta>
    return self.method_call(cur)
           ~~~~~~~~~~~~~~~~^^^^^
  File "/nix/store/qxxhbjhda3sm3v4j571vp2rzngcl5mi3-meson-1.8.0/lib/python3.13/site-packages/mesonbuild/interpreterbase/interpreterbase.py", line 565, in method_call
    res = obj.method_call(method_name, args, kwargs)
  File "/nix/store/qxxhbjhda3sm3v4j571vp2rzngcl5mi3-meson-1.8.0/lib/python3.13/site-packages/mesonbuild/interpreter/interpreterobjects.py", line 890, in method_call
    ret = method(state, args, kwargs)
  File "/nix/store/qxxhbjhda3sm3v4j571vp2rzngcl5mi3-meson-1.8.0/lib/python3.13/site-packages/mesonbuild/interpreterbase/decorators.py", line 62, in wrapped
    return f(*wrapped_args, **wrapped_kwargs)
  File "/nix/store/qxxhbjhda3sm3v4j571vp2rzngcl5mi3-meson-1.8.0/lib/python3.13/site-packages/mesonbuild/interpreterbase/decorators.py", line 237, in wrapper
    return f(*nargs, **wrapped_kwargs)
  File "/nix/store/qxxhbjhda3sm3v4j571vp2rzngcl5mi3-meson-1.8.0/lib/python3.13/site-packages/mesonbuild/modules/cmake.py", line 160, in include_directories
    assert isinstance(inc, build.IncludeDirs), 'for mypy'
           ~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: for mypy

meson.build:301:24: ERROR: Unhandled python exception

    This is a Meson bug and should be reported!
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.33, NixOS, 25.11 (Xantusia), 25.11.20250617.9e83b64`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/ny8c07vsrfwcb1c4i3jcpbi3qi4w9wy6-source`

### Notify maintainers

@hjones2199

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/418482
