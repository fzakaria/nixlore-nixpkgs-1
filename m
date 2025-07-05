From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] openmw: 0.48.0 -> 0.49.0
Date: Sat, 05 Jul 2025 12:26:42 +0000
Message-ID: <422562.c3038867973@nixpkgs.nixlore.dev>
In-Reply-To: <422562@nixpkgs.nixlore.dev>
References: <422562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422562#issuecomment-3038867973
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, seeing the same here.

## `nixpkgs-review` result for [#422562](https://github.com/NixOS/nixpkgs/pull/422562)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 422562`

Logs: https://github.com/keenanweaver/nixpkgs-review-gha/actions/runs/16087852553

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- openmw
- openmw-tes3mp
- portmod
- portmod.dist
- stuntrally

  :white_check_mark: 1 package built:

- mygui

---

Error logs: `x86_64-linux`

openmw
<pre>CMake Error at /nix/store/vi1g8i1qi7xhfs6a5bvpiw2l3hz38cbd-qtbase-5.15.17-dev/lib/cmake/Qt5/Qt5Config.cmake:28 (find_package):
  By not providing "FindQt5LinguistTools.cmake" in CMAKE_MODULE_PATH this
  project has asked CMake to find a package configuration file provided by
  "Qt5LinguistTools", but CMake did not find one.

  Could not find a package configuration file provided by "Qt5LinguistTools"
  with any of the following names:

    Qt5LinguistToolsConfig.cmake
    qt5linguisttools-config.cmake

  Add the installation prefix of "Qt5LinguistTools" to CMAKE_PREFIX_PATH or
  set "Qt5LinguistTools_DIR" to a directory containing one of the above
  files.  If "Qt5LinguistTools" provides a separate development package or
  SDK, be sure it has been installed.
Call Stack (most recent call first):
  CMakeLists.txt:254 (find_package)

-- Configuring incomplete, errors occurred!</pre>

stuntrally
<pre>      |                       ^~~~~~~~~~~~~~~
make[2]: *** [source/CMakeFiles/stuntrally.dir/build.make:144: source/CMakeFiles/stuntrally.dir/ogre/BaseApp_Create.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
In file included from /build/source/source/ogre/common/MessageBox/MessageBox.h:13:
/build/source/source/ogre/common/MessageBox/BaseLayout.h: In instantiation of 'T* wraps::BaseLayout::_createFakeWidget(MyGUI::Widget*) [with T = MyGUI::Widget]':
/build/source/source/ogre/common/MessageBox/BaseLayout.h:124:53:   required from here
  124 |                                                 mMainWidget = _createFakeWidget<MyGUI::Widget>(_parent);
      |                                                               ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~
/build/source/source/ogre/common/MessageBox/BaseLayout.h:212:86: error: cannot convert 'std::string_view' {aka 'std::basic_string_view<char>'} to 'const std::string&' {aka 'const std::__cxx11::basic_string<char>&'}
  212 |                         return static_cast<T*>(_createFakeWidgetT(T::getClassTypeName(), _parent));
      |                                                                   ~~~~~~~~~~~~~~~~~~~^~
      |                                                                                      |
      |                                                                                      std::string_view {aka std::basic_string_view<char>}
/build/source/source/ogre/common/MessageBox/BaseLayout.h:215:70: note:   initializing argument 1 of 'MyGUI::Widget* wraps::BaseLayout::_createFakeWidgetT(const std::string&, MyGUI::Widget*)'
  215 |                 MyGUI::Widget* _createFakeWidgetT(const std::string& _typeName, MyGUI::Widget* _parent)
      |                                                   ~~~~~~~~~~~~~~~~~~~^~~~~~~~~
make[2]: *** [source/CMakeFiles/stuntrally.dir/build.make:192: source/CMakeFiles/stuntrally.dir/ogre/CGui.cpp.o] Error 1
make[2]: *** [source/CMakeFiles/stuntrally.dir/build.make:176: source/CMakeFiles/stuntrally.dir/ogre/CGame.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:322: source/CMakeFiles/stuntrally.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- openmw
- portmod
- portmod.dist
- stuntrally

  :white_check_mark: 1 package built:

- mygui

---

Error logs: `aarch64-linux`

openmw
<pre>CMake Error at /nix/store/7rikqqq1ypk7789x7zy4kaimiykyv4lf-qtbase-5.15.17-dev/lib/cmake/Qt5/Qt5Config.cmake:28 (find_package):
  By not providing "FindQt5LinguistTools.cmake" in CMAKE_MODULE_PATH this
  project has asked CMake to find a package configuration file provided by
  "Qt5LinguistTools", but CMake did not find one.

  Could not find a package configuration file provided by "Qt5LinguistTools"
  with any of the following names:

    Qt5LinguistToolsConfig.cmake
    qt5linguisttools-config.cmake

  Add the installation prefix of "Qt5LinguistTools" to CMAKE_PREFIX_PATH or
  set "Qt5LinguistTools_DIR" to a directory containing one of the above
  files.  If "Qt5LinguistTools" provides a separate development package or
  SDK, be sure it has been installed.
Call Stack (most recent call first):
  CMakeLists.txt:254 (find_package)

-- Configuring incomplete, errors occurred!</pre>

stuntrally
<pre>/nix/store/kcrcq0nd1lj8yqsdxzsvqpij2vvj2dp3-mygui-3.4.3/include/MYGUI/MyGUI_Delegate.h:329:23: note: declared here
  329 |                 using CMultiDelegate0 MYGUI_OBSOLETE("use : MyGUI::delegates::MultiDelegate<>") = MultiDelegate<>;
      |                       ^~~~~~~~~~~~~~~
In file included from /build/source/source/ogre/common/MessageBox/MessageBox.h:13:
/build/source/source/ogre/common/MessageBox/BaseLayout.h: In instantiation of 'T* wraps::BaseLayout::_createFakeWidget(MyGUI::Widget*) [with T = MyGUI::Widget]':
/build/source/source/ogre/common/MessageBox/BaseLayout.h:124:53:   required from here
  124 |                                                 mMainWidget = _createFakeWidget<MyGUI::Widget>(_parent);
      |                                                               ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~
/build/source/source/ogre/common/MessageBox/BaseLayout.h:212:86: error: cannot convert 'std::string_view' {aka 'std::basic_string_view<char>'} to 'const std::string&' {aka 'const std::__cxx11::basic_string<char>&'}
  212 |                         return static_cast<T*>(_createFakeWidgetT(T::getClassTypeName(), _parent));
      |                                                                   ~~~~~~~~~~~~~~~~~~~^~
      |                                                                                      |
      |                                                                                      std::string_view {aka std::basic_string_view<char>}
/build/source/source/ogre/common/MessageBox/BaseLayout.h:215:70: note:   initializing argument 1 of 'MyGUI::Widget* wraps::BaseLayout::_createFakeWidgetT(const std::string&, MyGUI::Widget*)'
  215 |                 MyGUI::Widget* _createFakeWidgetT(const std::string& _typeName, MyGUI::Widget* _parent)
      |                                                   ~~~~~~~~~~~~~~~~~~~^~~~~~~~~
make[2]: *** [source/CMakeFiles/stuntrally.dir/build.make:176: source/CMakeFiles/stuntrally.dir/ogre/CGame.cpp.o] Error 1
make[2]: *** [source/CMakeFiles/stuntrally.dir/build.make:192: source/CMakeFiles/stuntrally.dir/ogre/CGui.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:322: source/CMakeFiles/stuntrally.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- mygui
- openmw

---

Error logs: `x86_64-darwin`

mygui
<pre>/nix/store/3i1ppww2zwv1rvhdf6svzqw6hc34a0qb-libcxx-19.1.7-dev/include/c++/v1/__fwd/string.h:23:29: note: template is declared here
   23 | struct _LIBCPP_TEMPLATE_VIS char_traits;
      |                             ^
In file included from <built-in>:1:
In file included from /nix/build/nix-build-mygui-3.4.3.drv-0/source/build/MyGUIEngine/CMakeFiles/MyGUIEngine.dir/cmake_pch.hxx:5:
In file included from /nix/build/nix-build-mygui-3.4.3.drv-0/source/MyGUIEngine/include/MyGUI_Precompiled.h:11:
In file included from /nix/build/nix-build-mygui-3.4.3.drv-0/source/MyGUIEngine/include/MyGUI_Common.h:12:
/nix/store/3i1ppww2zwv1rvhdf6svzqw6hc34a0qb-libcxx-19.1.7-dev/include/c++/v1/string:3087:29: error: implicit instantiation of undefined template 'std::char_traits<unsigned short>'
 3087 |   return insert(__pos, __s, traits_type::length(__s));
      |                             ^
/nix/build/nix-build-mygui-3.4.3.drv-0/source/MyGUIEngine/include/MyGUI_UString.h:649:10: note: in instantiation of member function 'std::basic_string<unsigned short>::insert' requested here
  649 |                         mData.insert(index, str);
      |                               ^
/nix/store/3i1ppww2zwv1rvhdf6svzqw6hc34a0qb-libcxx-19.1.7-dev/include/c++/v1/__fwd/string.h:23:29: note: template is declared here
   23 | struct _LIBCPP_TEMPLATE_VIS char_traits;
      |                             ^
4 errors generated.
make[2]: *** [MyGUIEngine/CMakeFiles/MyGUIEngine.dir/build.make:80: MyGUIEngine/CMakeFiles/MyGUIEngine.dir/cmake_pch.hxx.pch] Error 1
make[1]: *** [CMakeFiles/Makefile2:213: MyGUIEngine/CMakeFiles/MyGUIEngine.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- mygui
- openmw

---

Error logs: `aarch64-darwin`

mygui
<pre>/nix/store/h3ciy33gp08hqxrcmzlhyvc5cnbykj4z-libcxx-19.1.7-dev/include/c++/v1/__fwd/string.h:23:29: note: template is declared here
   23 | struct _LIBCPP_TEMPLATE_VIS char_traits;
      |                             ^
In file included from <built-in>:1:
In file included from /nix/build/nix-build-mygui-3.4.3.drv-0/source/build/MyGUIEngine/CMakeFiles/MyGUIEngine.dir/cmake_pch.hxx:5:
In file included from /nix/build/nix-build-mygui-3.4.3.drv-0/source/MyGUIEngine/include/MyGUI_Precompiled.h:11:
In file included from /nix/build/nix-build-mygui-3.4.3.drv-0/source/MyGUIEngine/include/MyGUI_Common.h:12:
/nix/store/h3ciy33gp08hqxrcmzlhyvc5cnbykj4z-libcxx-19.1.7-dev/include/c++/v1/string:3087:29: error: implicit instantiation of undefined template 'std::char_traits<unsigned short>'
 3087 |   return insert(__pos, __s, traits_type::length(__s));
      |                             ^
/nix/build/nix-build-mygui-3.4.3.drv-0/source/MyGUIEngine/include/MyGUI_UString.h:649:10: note: in instantiation of member function 'std::basic_string<unsigned short>::insert' requested here
  649 |                         mData.insert(index, str);
      |                               ^
/nix/store/h3ciy33gp08hqxrcmzlhyvc5cnbykj4z-libcxx-19.1.7-dev/include/c++/v1/__fwd/string.h:23:29: note: template is declared here
   23 | struct _LIBCPP_TEMPLATE_VIS char_traits;
      |                             ^
4 errors generated.
make[2]: *** [MyGUIEngine/CMakeFiles/MyGUIEngine.dir/build.make:80: MyGUIEngine/CMakeFiles/MyGUIEngine.dir/cmake_pch.hxx.pch] Error 1
make[1]: *** [CMakeFiles/Makefile2:213: MyGUIEngine/CMakeFiles/MyGUIEngine.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
