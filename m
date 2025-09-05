From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] openmw: 0.48.0 -> 0.49.0
Date: Fri, 05 Sep 2025 09:39:43 +0000
Message-ID: <422562.c3257727625@nixpkgs.nixlore.dev>
In-Reply-To: <422562@nixpkgs.nixlore.dev>
References: <422562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422562#issuecomment-3257727625
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 422562`
Commit: [`f63a34fc69c4b72dc14edf3c3263828cc41f634a`](https://github.com/NixOS/nixpkgs/commit/f63a34fc69c4b72dc14edf3c3263828cc41f634a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f63a34fc69c4b72dc14edf3c3263828cc41f634a..pull/422562/head))
Merge: [`1447d8f18f07f17249c0f71afcfa0483a9f1ddf2`](https://github.com/NixOS/nixpkgs/commit/1447d8f18f07f17249c0f71afcfa0483a9f1ddf2)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/17488012121

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- portmod
- portmod.dist
- stuntrally

  :white_check_mark: 3 packages built:

- collada-dom
- mygui
- openmw

---

Error logs: `x86_64-linux`

stuntrally
<pre>/build/source/source/ogre/common/MessageBox/BaseLayout.h:215:70: note:   initializing argument 1 of &#x27;MyGUI::Widget* wraps::BaseLayout::_createFakeWidgetT(const std::string&amp;, MyGUI::Widget*)&#x27;
  215 |                 MyGUI::Widget* _createFakeWidgetT(const std::string&amp; _typeName, MyGUI::Widget* _parent)
      |                                                   ~~~~~~~~~~~~~~~~~~~^~~~~~~~~
In file included from /build/source/source/ogre/common/MessageBox/MessageBox.h:13:
/build/source/source/ogre/common/MessageBox/BaseLayout.h: In instantiation of &#x27;T* wraps::BaseLayout::_createFakeWidget(MyGUI::Widget*) [with T = MyGUI::Widget]&#x27;:
/build/source/source/ogre/common/MessageBox/BaseLayout.h:124:53:   required from here
  124 |                                                 mMainWidget = _createFakeWidget&lt;MyGUI::Widget&gt;(_parent);
      |                                                               ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~
/build/source/source/ogre/common/MessageBox/BaseLayout.h:212:86: error: cannot convert &#x27;std::string_view&#x27; {aka &#x27;std::basic_string_view&lt;char&gt;&#x27;} to &#x27;const std::string&amp;&#x27; {aka &#x27;const std::__cxx11::basic_string&lt;char&gt;&amp;&#x27;}
  212 |                         return static_cast&lt;T*&gt;(_createFakeWidgetT(T::getClassTypeName(), _parent));
      |                                                                   ~~~~~~~~~~~~~~~~~~~^~
      |                                                                                      |
      |                                                                                      std::string_view {aka std::basic_string_view&lt;char&gt;}
/build/source/source/ogre/common/MessageBox/BaseLayout.h:215:70: note:   initializing argument 1 of &#x27;MyGUI::Widget* wraps::BaseLayout::_createFakeWidgetT(const std::string&amp;, MyGUI::Widget*)&#x27;
  215 |                 MyGUI::Widget* _createFakeWidgetT(const std::string&amp; _typeName, MyGUI::Widget* _parent)
      |                                                   ~~~~~~~~~~~~~~~~~~~^~~~~~~~~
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

stuntrally
<pre>/nix/store/g48igcmnpcrdp3wgw955l7jll4ffy6xk-mygui-3.4.3/include/MYGUI/MyGUI_Delegate.h:329:23: note: declared here
  329 |                 using CMultiDelegate0 MYGUI_OBSOLETE(&quot;use : MyGUI::delegates::MultiDelegate&lt;&gt;&quot;) = MultiDelegate&lt;&gt;;
      |                       ^~~~~~~~~~~~~~~
In file included from /build/source/source/ogre/common/MessageBox/MessageBox.h:13:
/build/source/source/ogre/common/MessageBox/BaseLayout.h: In instantiation of &#x27;T* wraps::BaseLayout::_createFakeWidget(MyGUI::Widget*) [with T = MyGUI::Widget]&#x27;:
/build/source/source/ogre/common/MessageBox/BaseLayout.h:124:53:   required from here
  124 |                                                 mMainWidget = _createFakeWidget&lt;MyGUI::Widget&gt;(_parent);
      |                                                               ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~
/build/source/source/ogre/common/MessageBox/BaseLayout.h:212:86: error: cannot convert &#x27;std::string_view&#x27; {aka &#x27;std::basic_string_view&lt;char&gt;&#x27;} to &#x27;const std::string&amp;&#x27; {aka &#x27;const std::__cxx11::basic_string&lt;char&gt;&amp;&#x27;}
  212 |                         return static_cast&lt;T*&gt;(_createFakeWidgetT(T::getClassTypeName(), _parent));
      |                                                                   ~~~~~~~~~~~~~~~~~~~^~
      |                                                                                      |
      |                                                                                      std::string_view {aka std::basic_string_view&lt;char&gt;}
/build/source/source/ogre/common/MessageBox/BaseLayout.h:215:70: note:   initializing argument 1 of &#x27;MyGUI::Widget* wraps::BaseLayout::_createFakeWidgetT(const std::string&amp;, MyGUI::Widget*)&#x27;
  215 |                 MyGUI::Widget* _createFakeWidgetT(const std::string&amp; _typeName, MyGUI::Widget* _parent)
      |                                                   ~~~~~~~~~~~~~~~~~~~^~~~~~~~~
make[2]: *** [source/CMakeFiles/stuntrally.dir/build.make:192: source/CMakeFiles/stuntrally.dir/ogre/CGui.cpp.o] Error 1
make[2]: *** [source/CMakeFiles/stuntrally.dir/build.make:176: source/CMakeFiles/stuntrally.dir/ogre/CGame.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:322: source/CMakeFiles/stuntrally.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
