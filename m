From: "Tombert" <Tombert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Natron compilation error, breaks build.
Date: Mon, 11 Nov 2024 02:04:30 +0000
Message-ID: <355107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355107
X-GitHub-Login: Tombert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Adding the Natron video compositing package breaks the build with a compilation error.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add natron a system package.
2. Rebuild

### Expected behavior

The nixos rebuild should work as normal.

### Additional context
```
[01m[K/build/source/build/Engine/Qt5/NatronEngine/app_wrapper.h:18:64:[m[K [01;31m[Kerror: [m[K'[01m[K::Effect[m[K' has not been declared
   18 |     inline void renderInternal_protected(bool forceBlocking, ::[01;31m[KEffect[m[K * writeNode, int firstFrame, int lastFrame, int frameStep) { App::renderInternal(forceBlocking, writeNode, firstFrame, lastFrame, frameStep); }
      |                                                                [01;31m[K^~~~~~[m[K
[01m[K/build/source/build/Engine/Qt5/NatronEngine/app_wrapper.h:[m[K In member function '[01m[Kvoid Natron::Python::AppWrapper::[01;32m[KrenderInternal_protected[m[K(bool, int*, int, int, int)[m[K':
[01m[K/build/source/build/Engine/Qt5/NatronEngine/app_wrapper.h:18:151:[m[K [01;31m[Kerror: [m[Kno matching function for call to '[01m[KNatron::Python::AppWrapper::renderInternal(bool&, int*&, int&, int&, int&)[m[K'
   18 |     inline void renderInternal_protected(bool forceBlocking, ::Effect * writeNode, int firstFrame, int lastFrame, int frameStep) { [01;31m[KApp::renderInternal(forceBlocking, writeNode, firstFrame, lastFrame, frameStep)[m[K; }
      |                                                                                                                                    [01;31m[K~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[K/build/source/build/Engine/Qt5/NatronEngine/natronengine_python.h:20[m[K,
                 from [01m[K/build/source/build/Engine/Qt5/NatronEngine/app_wrapper.cpp:29[m[K:
[01m[K/build/source/Engine/./PyAppInstance.h:329:10:[m[K [01;36m[Knote: [m[Kcandidate: '[01m[Kvoid Natron::Python::App::[01;32m[KrenderInternal[m[K(bool, Natron::Python::Effect*, int, int, int)[m[K'
  329 |     void [01;36m[KrenderInternal[m[K(bool forceBlocking, Effect* writeNode, int firstFrame, int lastFrame, int frameStep);
      |          [01;36m[K^~~~~~~~~~~~~~[m[K
[01m[K/build/source/Engine/./PyAppInstance.h:329:53:[m[K [01;36m[Knote: [m[K  no known conversion for argument 2 from '[01m[Kint*[m[K' to '[01m[KNatron::Python::Effect*[m[K'
  329 |     void renderInternal(bool forceBlocking, [01;36m[KEffect* writeNode[m[K, int firstFrame, int lastFrame, int frameStep);
      |                                             [01;36m[K~~~~~~~~^~~~~~~~~[m[K
[01m[K/build/source/Engine/./PyAppInstance.h:330:10:[m[K [01;36m[Knote: [m[Kcandidate: '[01m[Kvoid Natron::Python::App::[01;32m[KrenderInternal[m[K(bool, const std::__cxx11::list<Natron::Python::Effect*>&, const std::__cxx11::list<int>&, const std::__cxx11::list<int>&, const std::__cxx11::list<int>&)[m[K'
  330 |     void [01;36m[KrenderInternal[m[K(bool forceBlocking, const std::list<Effect*>& effects, const std::list<int>& firstFrames, const std::list<int>& lastFrames,
      |          [01;36m[K^~~~~~~~~~~~~~[m[K
[01m[K/build/source/Engine/./PyAppInstance.h:330:71:[m[K [01;36m[Knote: [m[K  no known conversion for argument 2 from '[01m[Kint*[m[K' to '[01m[Kconst std::__cxx11::list<Natron::Python::Effect*>&[m[K'
  330 |     void renderInternal(bool forceBlocking, [01;36m[Kconst std::list<Effect*>& effects[m[K, const std::list<int>& firstFrames, const std::list<int>& lastFrames,
      |                                             [01;36m[K~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~[m[K
[ 54%] [32mBuilding CXX object Engine/CMakeFiles/NatronEngine.dir/Qt5/NatronEngine/int2dtuple_wrapper.cpp.o[0m
[ 54%] [32mBuilding CXX object Engine/CMakeFiles/NatronEngine.dir/Qt5/NatronEngine/int2dparam_wrapper.cpp.o[0m
[ 54%] [32mBuilding CXX object Engine/CMakeFiles/NatronEngine.dir/Qt5/NatronEngine/int3dtuple_wrapper.cpp.o[0m
make[2]: *** [Engine/CMakeFiles/NatronEngine.dir/build.make:2507: Engine/CMakeFiles/NatronEngine.dir/Qt5/NatronEngine/app_wrapper.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
In file included from [01m[K/build/source/build/Engine/Qt5/NatronEngine/param_wrapper.cpp:32[m[K:
[01m[K/build/source/build/Engine/Qt5/NatronEngine/param_wrapper.h:13:71:[m[K [01;31m[Kerror: [m[K'[01m[K::Param[m[K' has not been declared
   13 |     inline void _addAsDependencyOf_protected(int fromExprDimension, ::[01;31m[KParam[m[K * param, int thisDimension) { Param::_addAsDependencyOf(fromExprDimension, param, thisDimension); }
      |                                                                       [01;31m[K^~~~~[m[K
[01m[K/build/source/build/Engine/Qt5/NatronEngine/param_wrapper.h:[m[K In member function '[01m[Kvoid Natron::Python::ParamWrapper::[01;32m[K_addAsDependencyOf_protected[m[K(int, int*, int)[m[K':
[01m[K/build/source/build/Engine/Qt5/NatronEngine/param_wrapper.h:13:152:[m[K [01;31m[Kerror: [m[Kcannot convert '[01m[Kint*[m[K' to '[01m[KNatron::Python::Param*[m[K'
   13 |     inline void _addAsDependencyOf_protected(int fromExprDimension, ::Param * param, int thisDimension) { Param::_addAsDependencyOf(fromExprDimension, [01;31m[Kparam[m[K, thisDimension); }
      |                                                                                                                                                        [01;31m[K^~~~~[m[K
      |                                                                                                                                                        [01;31m[K|[m[K
      |                                                                                                                                                        [01;31m[Kint*[m[K
In file included from [01m[K/build/source/build/Engine/Qt5/NatronEngine/natronengine_python.h:18[m[K,
                 from [01m[K/build/source/build/Engine/Qt5/NatronEngine/param_wrapper.cpp:29[m[K:
[01m[K/build/source/Engine/./PyParameter.h:198:59:[m[K [01;36m[Knote: [m[K  initializing argument 2 of '[01m[Kvoid Natron::Python::Param::[01;32m[K_addAsDependencyOf[m[K(int, Natron::Python::Param*, int)[m[K'
  198 |     void _addAsDependencyOf(int fromExprDimension, [01;36m[KParam* param[m[K, int thisDimension);
      |                                                    [01;36m[K~~~~~~~^~~~~[m[K
[01m[K/build/source/build/Engine/Qt5/NatronEngine/param_wrapper.cpp:[m[K In function '[01m[KPyObject*[01;32m[K Sbk_ParamFunc__addAsDependencyOf[m[K(PyObject*, PyObject*)[m[K':
[01m[K/build/source/build/Engine/Qt5/NatronEngine/param_wrapper.cpp:135:105:[m[K [01;31m[Kerror: [m[Kcannot convert '[01m[KNatron::Python::Param*[m[K' to '[01m[Kint*[m[K'
  135 |             static_cast<::ParamWrapper *>(cppSelf)->ParamWrapper::_addAsDependencyOf_protected(cppArg0, [01;31m[KcppArg1[m[K, cppArg2);
      |                                                                                                         [01;31m[K^~~~~~~[m[K
      |                                                                                                         [01;31m[K|[m[K
      |                                                                                                         [01;31m[KNatron::Python::Param*[m[K
[01m[K/build/source/build/Engine/Qt5/NatronEngine/param_wrapper.h:13:79:[m[K [01;36m[Knote: [m[K  initializing argument 2 of '[01m[Kvoid Natron::Python::ParamWrapper::[01;32m[K_addAsDependencyOf_protected[m[K(int, int*, int)[m[K'
   13 |     inline void _addAsDependencyOf_protected(int fromExprDimension, [01;36m[K::Param * param[m[K, int thisDimension) { Param::_addAsDependencyOf(fromExprDimension, param, thisDimension); }
      |                                                                     [01;36m[K~~~~~~~~~~^~~~~[m[K
make[2]: *** [Engine/CMakeFiles/NatronEngine.dir/build.make:2563: Engine/CMakeFiles/NatronEngine.dir/Qt5/NatronEngine/param_wrapper.cpp.o] Error 1
In file included from [01m[K/build/source/build/Engine/Qt5/NatronEngine/animatedparam_wrapper.cpp:32[m[K:
[01m[K/build/source/build/Engine/Qt5/NatronEngine/animatedparam_wrapper.h:13:71:[m[K [01;31m[Kerror: [m[K'[01m[K::Param[m[K' has not been declared
   13 |     inline void _addAsDependencyOf_protected(int fromExprDimension, ::[01;31m[KParam[m[K * param, int thisDimension) { AnimatedParam::_addAsDependencyOf(fromExprDimension, param, thisDimension); }
      |                                                                       [01;31m[K^~~~~[m[K
[01m[K/build/source/build/Engine/Qt5/NatronEngine/animatedparam_wrapper.h:[m[K In member function '[01m[Kvoid Natron::Python::AnimatedParamWrapper::[01;32m[K_addAsDependencyOf_protected[m[K(int, int*, int)[m[K':
[01m[K/build/source/build/Engine/Qt5/NatronEngine/animatedparam_wrapper.h:13:160:[m[K [01;31m[Kerror: [m[Kcannot convert '[01m[Kint*[m[K' to '[01m[KNatron::Python::Param*[m[K'
   13 |     inline void _addAsDependencyOf_protected(int fromExprDimension, ::Param * param, int thisDimension) { AnimatedParam::_addAsDependencyOf(fromExprDimension, [01;31m[Kparam[m[K, thisDimension); }
      |                                                                                                                                                                [01;31m[K^~~~~[m[K
      |                                                                                                                                                                [01;31m[K|[m[K
      |                                                                                                                                                                [01;31m[Kint*[m[K
In file included from [01m[K/build/source/build/Engine/Qt5/NatronEngine/natronengine_python.h:18[m[K,
                 from [01m[K/build/source/build/Engine/Qt5/NatronEngine/animatedparam_wrapper.cpp:29[m[K:
[01m[K/build/source/Engine/./PyParameter.h:198:59:[m[K [01;36m[Knote: [m[K  initializing argument 2 of '[01m[Kvoid Natron::Python::Param::[01;32m[K_addAsDependencyOf[m[K(int, Natron::Python::Param*, int)[m[K'
  198 |     void _addAsDependencyOf(int fromExprDimension, [01;36m[KParam* param[m[K, int thisDimension);
      |                                                    [01;36m[K~~~~~~~^~~~~[m[K
[01m[K/build/source/build/Engine/Qt5/NatronEngine/animatedparam_wrapper.h:[m[K At global scope:
[01m[K/build/source/build/Engine/Qt5/NatronEngine/animatedparam_wrapper.h:30:71:[m[K [01;31m[Kerror: [m[K'[01m[K::Param[m[K' has not been declared
   30 |     inline void _addAsDependencyOf_protected(int fromExprDimension, ::[01;31m[KParam[m[K * param, int thisDimension) { Param::_addAsDependencyOf(fromExprDimension, param, thisDimension); }
      |                                                                       [01;31m[K^~~~~[m[K
[01m[K/build/source/build/Engine/Qt5/NatronEngine/animatedparam_wrapper.h:[m[K In member function '[01m[Kvoid Natron::Python::ParamWrapper::[01;32m[K_addAsDependencyOf_protected[m[K(int, int*, int)[m[K':
[01m[K/build/source/build/Engine/Qt5/NatronEngine/animatedparam_wrapper.h:30:152:[m[K [01;31m[Kerror: [m[Kcannot convert '[01m[Kint*[m[K' to '[01m[KNatron::Python::Param*[m[K'
   30 |     inline void _addAsDependencyOf_protected(int fromExprDimension, ::Param * param, int thisDimension) { Param::_addAsDependencyOf(fromExprDimension, [01;31m[Kparam[m[K, thisDimension); }
      |                                                                                                                                                        [01;31m[K^~~~~[m[K
      |                                                                                                                                                        [01;31m[K|[m[K
      |                                                                                                                                                        [01;31m[Kint*[m[K
[01m[K/build/source/Engine/./PyParameter.h:198:59:[m[K [01;36m[Knote: [m[K  initializing argument 2 of '[01m[Kvoid Natron::Python::Param::[01;32m[K_addAsDependencyOf[m[K(int, Natron::Python::Param*, int)[m[K'
  198 |     void _addAsDependencyOf(int fromExprDimension, [01;36m[KParam* param[m[K, int thisDimension);
      |                                                    [01;36m[K~~~~~~~^~~~~[m[K
In file included from [01m[K/build/source/build/Engine/Qt5/NatronEngine/intparam_wrapper.cpp:32[m[K:
[01m[K/build/source/build/Engine/Qt5/NatronEngine/intparam_wrapper.h:29:71:[m[K [01;31m[Kerror: [m[K'[01m[K::Param[m[K' has not been declared
   29 |     inline void _addAsDependencyOf_protected(int fromExprDimension, ::[01;31m[KParam[m[K * param, int thisDimension) { AnimatedParam::_addAsDependencyOf(fromExprDimension, param, thisDimension); }
      |                                                                       [01;31m[K^~~~~[m[K
[01m[K/build/source/build/Engine/Qt5/NatronEngine/intparam_wrapper.h:[m[K In member function '[01m[Kvoid Natron::Python::AnimatedParamWrapper::[01;32m[K_addAsDependencyOf_protected[m[K(int, int*, int)[m[K':
[01m[K/build/source/build/Engine/Qt5/NatronEngine/intparam_wrapper.h:29:160:[m[K [01;31m[Kerror: [m[Kcannot convert '[01m[Kint*[m[K' to '[01m[KNatron::Python::Param*[m[K'
   29 |     inline void _addAsDependencyOf_protected(int fromExprDimension, ::Param * param, int thisDimension) { AnimatedParam::_addAsDependencyOf(fromExprDimension, [01;31m[Kparam[m[K, thisDimension); }
      |                                                                                                                                                                [01;31m[K^~~~~[m[K
      |                                                                                                                                                                [01;31m[K|[m[K
      |                                                                                                                                                                [01;31m[Kint*[m[K
In file included from [01m[K/build/source/build/Engine/Qt5/NatronEngine/natronengine_python.h:18[m[K,
                 from [01m[K/build/source/build/Engine/Qt5/NatronEngine/intparam_wrapper.cpp:29[m[K:
[01m[K/build/source/Engine/./PyParameter.h:198:59:[m[K [01;36m[Knote: [m[K  initializing argument 2 of '[01m[Kvoid Natron::Python::Param::[01;32m[K_addAsDependencyOf[m[K(int, Natron::Python::Param*, int)[m[K'
  198 |     void _addAsDependencyOf(int fromExprDimension, [01;36m[KParam* param[m[K, int thisDimension);
      |                                                    [01;36m[K~~~~~~~^~~~~[m[K
[01m[K/build/source/build/Engine/Qt5/NatronEngine/intparam_wrapper.h:[m[K At global scope:
[01m[K/build/source/build/Engine/Qt5/NatronEngine/intparam_wrapper.h:48:71:[m[K [01;31m[Kerror: [m[K'[01m[K::Param[m[K' has not been declared
   48 |     inline void _addAsDependencyOf_protected(int fromExprDimension, ::[01;31m[KParam[m[K * param, int thisDimension) { Param::_addAsDependencyOf(fromExprDimension, param, thisDimension); }
      |                                                                       [01;31m[K^~~~~[m[K
[01m[K/build/source/build/Engine/Qt5/NatronEngine/intparam_wrapper.h:[m[K In member function '[01m[Kvoid Natron::Python::ParamWrapper::[01;32m[K_addAsDependencyOf_protected[m[K(int, int*, int)[m[K':
[01m[K/build/source/build/Engine/Qt5/NatronEngine/intparam_wrapper.h:48:152:[m[K [01;31m[Kerror: [m[Kcannot convert '[01m[Kint*[m[K' to '[01m[KNatron::Python::Param*[m[K'
   48 |     inline void _addAsDependencyOf_protected(int fromExprDimension, ::Param * param, int thisDimension) { Param::_addAsDependencyOf(fromExprDimension, [01;31m[Kparam[m[K, thisDimension); }
      |                                                                                                                                                        [01;31m[K^~~~~[m[K
      |                                                                                                                                                        [01;31m[K|[m[K
      |                                                                                                                                                        [01;31m[Kint*[m[K
[01m[K/build/source/Engine/./PyParameter.h:198:59:[m[K [01;36m[Knote: [m[K  initializing argument 2 of '[01m[Kvoid Natron::Python::Param::[01;32m[K_addAsDependencyOf[m[K(int, Natron::Python::Param*, int)[m[K'
  198 |     void _addAsDependencyOf(int fromExprDimension, [01;36m[KParam* param[m[K, int thisDimension);
      |                                                    [01;36m[K~~~~~~~^~~~~[m[K
make[2]: *** [Engine/CMakeFiles/NatronEngine.dir/build.make:2577: Engine/CMakeFiles/NatronEngine.dir/Qt5/NatronEngine/animatedparam_wrapper.cpp.o] Error 1
In file included from [01m[K/build/source/build/Engine/Qt5/NatronEngine/int2dparam_wrapper.cpp:32[m[K:
[01m[K/build/source/build/Engine/Qt5/NatronEngine/int2dparam_wrapper.h:47:71:[m[K [01;31m[Kerror: [m[K'[01m[K::Param[m[K' has not been declared
   47 |     inline void _addAsDependencyOf_protected(int fromExprDimension, ::[01;31m[KParam[m[K * param, int thisDimension) { AnimatedParam::_addAsDependencyOf(fromExprDimension, param, thisDimension); }
      |                                                                       [01;31m[K^~~~~[m[K
[01m[K/build/source/build/Engine/Qt5/NatronEngine/int2dparam_wrapper.h:[m[K In member function '[01m[Kvoid Natron::Python::AnimatedParamWrapper::[01;32m[K_addAsDependencyOf_protected[m[K(int, int*, int)[m[K':
[01m[K/build/source/build/Engine/Qt5/NatronEngine/int2dparam_wrapper.h:47:160:[m[K [01;31m[Kerror: [m[Kcannot convert '[01m[Kint*[m[K' to '[01m[KNatron::Python::Param*[m[K'
   47 |     inline void _addAsDependencyOf_protected(int fromExprDimension, ::Param * param, int thisDimension) { AnimatedParam::_addAsDependencyOf(fromExprDimension, [01;31m[Kparam[m[K, thisDimension); }
      |                                                                                                                                                                [01;31m[K^~~~~[m[K
      |                                                                                                                                                                [01;31m[K|[m[K
      |                                                                                                                                                                [01;31m[Kint*[m[K
In file included from [01m[K/build/source/build/Engine/Qt5/NatronEngine/natronengine_python.h:18[m[K,
                 from [01m[K/build/source/build/Engine/Qt5/NatronEngine/int2dparam_wrapper.cpp:29[m[K:
[01m[K/build/source/Engine/./PyParameter.h:198:59:[m[K [01;36m[Knote: [m[K  initializing argument 2 of '[01m[Kvoid Natron::Python::Param::[01;32m[K_addAsDependencyOf[m[K(int, Natron::Python::Param*, int)[m[K'
  198 |     void _addAsDependencyOf(int fromExprDimension, [01;36m[KParam* param[m[K, int thisDimension);
      |                                                    [01;36m[K~~~~~~~^~~~~[m[K
[01m[K/build/source/build/Engine/Qt5/NatronEngine/int2dparam_wrapper.h:[m[K At global scope:
[01m[K/build/source/build/Engine/Qt5/NatronEngine/int2dparam_wrapper.h:66:71:[m[K [01;31m[Kerror: [m[K'[01m[K::Param[m[K' has not been declared
   66 |     inline void _addAsDependencyOf_protected(int fromExprDimension, ::[01;31m[KParam[m[K * param, int thisDimension) { Param::_addAsDependencyOf(fromExprDimension, param, thisDimension); }
      |                                                                       [01;31m[K^~~~~[m[K
[01m[K/build/source/build/Engine/Qt5/NatronEngine/int2dparam_wrapper.h:[m[K In member function '[01m[Kvoid Natron::Python::ParamWrapper::[01;32m[K_addAsDependencyOf_protected[m[K(int, int*, int)[m[K':
[01m[K/build/source/build/Engine/Qt5/NatronEngine/int2dparam_wrapper.h:66:152:[m[K [01;31m[Kerror: [m[Kcannot convert '[01m[Kint*[m[K' to '[01m[KNatron::Python::Param*[m[K'
   66 |     inline void _addAsDependencyOf_protected(int fromExprDimension, ::Param * param, int thisDimension) { Param::_addAsDependencyOf(fromExprDimension, [01;31m[Kparam[m[K, thisDimension); }
      |                                                                                                                                                        [01;31m[K^~~~~[m[K
      |                                                                                                                                                        [01;31m[K|[m[K
      |                                                                                                                                                        [01;31m[Kint*[m[K
[01m[K/build/source/Engine/./PyParameter.h:198:59:[m[K [01;36m[Knote: [m[K  initializing argument 2 of '[01m[Kvoid Natron::Python::Param::[01;32m[K_addAsDependencyOf[m[K(int, Natron::Python::Param*, int)[m[K'
  198 |     void _addAsDependencyOf(int fromExprDimension, [01;36m[KParam* param[m[K, int thisDimension);
      |                                                    [01;36m[K~~~~~~~^~~~~[m[K
make[2]: *** [Engine/CMakeFiles/NatronEngine.dir/build.make:2591: Engine/CMakeFiles/NatronEngine.dir/Qt5/NatronEngine/intparam_wrapper.cpp.o] Error 1
make[2]: *** [Engine/CMakeFiles/NatronEngine.dir/build.make:2619: Engine/CMakeFiles/NatronEngine.dir/Qt5/NatronEngine/int2dparam_wrapper.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:815: Engine/CMakeFiles/NatronEngine.dir/all] Error 2
make: *** [Makefile:146: all] Error 2



```
### Notify maintainers

@puffnfresh

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.6, NixOS, 24.11 (Vicuna), 24.11.20241109.76612b1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/0sxsfzswhjck7f4sbsvznz285s4i7y64-source`
 -

 ```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/355107
