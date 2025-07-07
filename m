From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] openmw: 0.48.0 -> 0.49.0
Date: Mon, 07 Jul 2025 12:15:19 +0000
Message-ID: <422562.c3044784646@nixpkgs.nixlore.dev>
In-Reply-To: <422562@nixpkgs.nixlore.dev>
References: <422562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422562#issuecomment-3044784646
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed playing on x86_64-linux. Also didn't break any of my mod setups.

## `nixpkgs-review` result for [#422562](https://github.com/NixOS/nixpkgs/pull/422562)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 422562`

Logs: https://github.com/keenanweaver/nixpkgs-review-gha/actions/runs/16114671131

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- openmw-tes3mp
- portmod
- portmod.dist
- stuntrally

  :white_check_mark: 3 packages built:

- collada-dom
- mygui
- openmw

---

Error logs: `x86_64-linux`

portmod
<pre>FAILED test/test_vfs.py::test_find_file - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
FAILED test/test_vfs.py::test_local_vfs - assert (None)
FAILED test/test_vfs.py::test_remove_vfs - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_prefix_cli.py::test_validate - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_prefix_cli.py::test_info[True] - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_prefix_cli.py::test_info[False] - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_prefix_cli.py::test_search - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_prefix_cli.py::test_use - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_prefix_cli.py::test_mirror - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_add_remove_global - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_disable_global - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_disable_reenable_global - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_add_remove_mod - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_add_remove_global_mod - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_disable_modflags - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_disable_global_on_modflags - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_disable_reenable_modflags - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_disable_reenable_global_modflags - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_texture_size_override - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
= 45 failed, 116 passed, 4 skipped, 11 deselected, 1 xfailed, 1 warning, 16 errors in 13.60s =</pre>

stuntrally
<pre>      |                                                   ~~~~~~~~~~~~~~~~~~~^~~~~~~~~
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
make[2]: *** [source/CMakeFiles/stuntrally.dir/build.make:144: source/CMakeFiles/stuntrally.dir/ogre/BaseApp_Create.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [source/CMakeFiles/stuntrally.dir/build.make:192: source/CMakeFiles/stuntrally.dir/ogre/CGui.cpp.o] Error 1
make[2]: *** [source/CMakeFiles/stuntrally.dir/build.make:176: source/CMakeFiles/stuntrally.dir/ogre/CGame.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:322: source/CMakeFiles/stuntrally.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- portmod
- portmod.dist
- stuntrally

  :white_check_mark: 3 packages built:

- collada-dom
- mygui
- openmw

---

Error logs: `aarch64-linux`

portmod
<pre>FAILED test/test_vfs.py::test_find_file - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
FAILED test/test_vfs.py::test_local_vfs - assert (None)
FAILED test/test_vfs.py::test_remove_vfs - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_prefix_cli.py::test_validate - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_prefix_cli.py::test_info[True] - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_prefix_cli.py::test_info[False] - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_prefix_cli.py::test_search - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_prefix_cli.py::test_use - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_prefix_cli.py::test_mirror - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_add_remove_global - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_disable_global - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_disable_reenable_global - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_add_remove_mod - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_add_remove_global_mod - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_disable_modflags - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_disable_global_on_modflags - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_disable_reenable_modflags - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_disable_reenable_global_modflags - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_texture_size_override - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
= 45 failed, 116 passed, 4 skipped, 11 deselected, 1 xfailed, 1 warning, 16 errors in 12.56s =</pre>

stuntrally
<pre>/nix/store/wflrkj1lcfwnl8sng1zf3vfwhzyyk2al-mygui-3.4.3/include/MYGUI/MyGUI_Delegate.h:329:23: note: declared here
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

  :x: 3 packages failed to build:

- collada-dom
- mygui
- openmw

---

Error logs: `x86_64-darwin`

collada-dom
<pre>/nix/build/nix-build-collada-dom-0-unstable-2020-01-03.drv-0/source/dom/external-libs/zlib-1.2.5/zutil.c:300:22: warning: a function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
  300 | voidpf ZLIB_INTERNAL zcalloc (opaque, items, size)
      |                      ^
/nix/build/nix-build-collada-dom-0-unstable-2020-01-03.drv-0/source/dom/external-libs/zlib-1.2.5/zutil.c:310:20: warning: a function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
  310 | void ZLIB_INTERNAL zcfree (opaque, ptr)
      |                    ^
3 warnings generated.
[  6%] Building C object dom/external-libs/pcre-8.02/CMakeFiles/pcre_local.dir/pcre_refcount.c.o
[  7%] Linking C static library libz.a
[  8%] Building C object dom/external-libs/pcre-8.02/CMakeFiles/pcre_local.dir/pcre_study.c.o
[  8%] Building C object dom/external-libs/pcre-8.02/CMakeFiles/pcre_local.dir/pcre_tables.c.o
[  8%] Built target zlib
[  8%] Building C object dom/external-libs/pcre-8.02/CMakeFiles/pcre_local.dir/pcre_try_flipped.c.o
[  8%] Building C object dom/external-libs/pcre-8.02/CMakeFiles/pcre_local.dir/pcre_ucd.c.o
[  8%] Building C object dom/external-libs/pcre-8.02/CMakeFiles/pcre_local.dir/pcre_valid_utf8.c.o
[  9%] Building C object dom/external-libs/pcre-8.02/CMakeFiles/pcre_local.dir/pcre_version.c.o
[  9%] Building C object dom/external-libs/pcre-8.02/CMakeFiles/pcre_local.dir/pcre_xclass.c.o
[  9%] Linking C static library libpcre_local.a
[  9%] Built target pcre_local
make: *** [Makefile:136: all] Error 2</pre>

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

  :x: 3 packages failed to build:

- collada-dom
- mygui
- openmw

---

Error logs: `aarch64-darwin`

collada-dom
<pre>[  6%] Linking C static library libz.a
[  6%] Built target zlib
[  6%] Building C object dom/external-libs/pcre-8.02/CMakeFiles/pcre_local.dir/pcre_fullinfo.c.o
[  6%] Building C object dom/external-libs/pcre-8.02/CMakeFiles/pcre_local.dir/pcre_get.c.o
[  6%] Building C object dom/external-libs/pcre-8.02/CMakeFiles/pcre_local.dir/pcre_globals.c.o
[  7%] Building C object dom/external-libs/pcre-8.02/CMakeFiles/pcre_local.dir/pcre_info.c.o
[  7%] Building C object dom/external-libs/pcre-8.02/CMakeFiles/pcre_local.dir/pcre_newline.c.o
[  7%] Building C object dom/external-libs/pcre-8.02/CMakeFiles/pcre_local.dir/pcre_maketables.c.o
[  7%] Building C object dom/external-libs/pcre-8.02/CMakeFiles/pcre_local.dir/pcre_ord2utf8.c.o
[  7%] Building C object dom/external-libs/pcre-8.02/CMakeFiles/pcre_local.dir/pcre_refcount.c.o
[  8%] Building C object dom/external-libs/pcre-8.02/CMakeFiles/pcre_local.dir/pcre_study.c.o
[  8%] Building C object dom/external-libs/pcre-8.02/CMakeFiles/pcre_local.dir/pcre_tables.c.o
[  8%] Building C object dom/external-libs/pcre-8.02/CMakeFiles/pcre_local.dir/pcre_try_flipped.c.o
[  8%] Building C object dom/external-libs/pcre-8.02/CMakeFiles/pcre_local.dir/pcre_ucd.c.o
[  8%] Building C object dom/external-libs/pcre-8.02/CMakeFiles/pcre_local.dir/pcre_valid_utf8.c.o
[  8%] Building C object dom/external-libs/pcre-8.02/CMakeFiles/pcre_local.dir/pcre_xclass.c.o
[  9%] Building C object dom/external-libs/pcre-8.02/CMakeFiles/pcre_local.dir/pcre_version.c.o
[  9%] Linking C static library libpcre_local.a
[  9%] Built target pcre_local
make: *** [Makefile:136: all] Error 2</pre>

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
