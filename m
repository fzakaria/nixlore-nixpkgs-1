From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gpupad
Date: Wed, 23 Apr 2025 13:53:23 +0000
Message-ID: <401129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401129
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce
```sh
cd nixpkgs
git pull
nix build .#gpupad
```
https://hydra.nixos.org/search?query=gpupad

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

295227232

### Relevant log output
```console
[ 54%] Automatic MOC and UIC for target gpupad
[ 54%] Built target gpupad_autogen
[ 56%] Automatic RCC for src/resources.qrc
[ 64%] Building CXX object CMakeFiles/gpupad.dir/Unity/unity_5_cxx.cxx.o
[ 67%] Building CXX object CMakeFiles/gpupad.dir/Unity/unity_4_cxx.cxx.o
[ 67%] Building CXX object CMakeFiles/gpupad.dir/Unity/unity_13_cxx.cxx.o
[ 67%] Building CXX object CMakeFiles/gpupad.dir/Unity/unity_12_cxx.cxx.o
[ 70%] Building CXX object CMakeFiles/gpupad.dir/Unity/unity_3_cxx.cxx.o
[ 72%] Building CXX object CMakeFiles/gpupad.dir/Unity/unity_11_cxx.cxx.o
[ 75%] Building CXX object CMakeFiles/gpupad.dir/Unity/unity_2_cxx.cxx.o
[ 78%] Building CXX object CMakeFiles/gpupad.dir/Unity/unity_10_cxx.cxx.o
[ 81%] Building CXX object CMakeFiles/gpupad.dir/Unity/unity_9_cxx.cxx.o
[ 83%] Building CXX object CMakeFiles/gpupad.dir/Unity/unity_8_cxx.cxx.o
[ 86%] Building CXX object CMakeFiles/gpupad.dir/Unity/unity_7_cxx.cxx.o
[ 89%] Building CXX object CMakeFiles/gpupad.dir/Unity/unity_6_cxx.cxx.o
[ 91%] Building CXX object CMakeFiles/gpupad.dir/Unity/unity_1_cxx.cxx.o
[ 94%] Building CXX object CMakeFiles/gpupad.dir/Unity/unity_0_cxx.cxx.o
[ 97%] Building CXX object CMakeFiles/gpupad.dir/gpupad_autogen/UVLADIE3JM/qrc_resources.cpp.o
In file included from /build/source/libs/KDGpu/src/KDGpu/../KDGpu/bind_group.h:13,
                 from /build/source/src/render/vulkan/VKContext.h:13,
                 from /build/source/src/render/vulkan/KDGpuEnums.h:3,
                 from /build/source/src/render/vulkan/VKItem.h:5,
                 from /build/source/src/render/vulkan/VKPrintf.h:3,
                 from /build/source/src/render/vulkan/VKPrintf.cpp:2,
                 from /build/source/build/CMakeFiles/gpupad.dir/Unity/unity_8_cxx.cxx:4:
/build/source/libs/KDGpu/src/KDGpu/../KDGpu/bind_group_description.h: In constructor 'KDGpu::BindingResource::Resource::Resource()':
/build/source/libs/KDGpu/src/KDGpu/../KDGpu/bind_group_description.h:148:33: warning: 'void* memset(void*, int, size_t)' clearing an object of non-trivial type 'union KDGpu::BindingResource::Resource'; use assignment or value-initialization instead [-Wclass-memaccess]
  148 |         Resource() { std::memset(this, 0, sizeof(Resource)); }
      |                      ~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/libs/KDGpu/src/KDGpu/../KDGpu/bind_group_description.h:147:11: note: 'union KDGpu::BindingResource::Resource' declared here
  147 |     union Resource {
      |           ^~~~~~~~
In file included from /build/source/build/gpupad_autogen/BEEK2DM3ON/moc_singleapplication_p.cpp:9,
                 from /build/source/build/gpupad_autogen/mocs_compilation.cpp:3,
                 from /build/source/build/CMakeFiles/gpupad.dir/Unity/unity_0_cxx.cxx:4:
/build/source/build/gpupad_autogen/BEEK2DM3ON/../../../libs/SingleApplication/singleapplication_p.h:100:41: error: field 'connectionMap' has incomplete type 'QMap<QLocalSocket*, ConnectionInfo>'
  100 |     QMap<QLocalSocket*, ConnectionInfo> connectionMap;
      |                                         ^~~~~~~~~~~~~
In file included from /nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qtypeinfo.h:9,
                 from /nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qglobal.h:45,
                 from /nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/QtGlobal:1,
                 from /build/source/build/gpupad_autogen/BEEK2DM3ON/../../../libs/SingleApplication/singleapplication.h:26,
                 from /build/source/build/gpupad_autogen/BEEK2DM3ON/moc_singleapplication.cpp:9,
                 from /build/source/build/gpupad_autogen/mocs_compilation.cpp:2:
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qcontainerfwd.h:23:43: note: declaration of 'class QMap<QLocalSocket*, ConnectionInfo>'
   23 | template <typename Key, typename T> class QMap;
      |                                           ^~~~
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.17, NixOS, 25.05 (Warbler), 25.05.20250325.25d1b84`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/9pczav9p5fbrd6adnnx6zrl73jbn6a6j-source`

### Notify maintainers

@TomaSajt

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
GitHub: https://github.com/NixOS/nixpkgs/issues/401129
