From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] openmw: 0.48.0 -> 0.49.0
Date: Sat, 05 Jul 2025 19:36:21 +0000
Message-ID: <422562.c3039788549@nixpkgs.nixlore.dev>
In-Reply-To: <422562@nixpkgs.nixlore.dev>
References: <422562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422562#issuecomment-3039788549
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 422562`
Commit: `d94191894b66dbc941768633c0526f54c14971ab`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- openmw-tes3mp
- stuntrally

  :white_check_mark: 4 packages built:

- mygui
- openmw
- portmod
- portmod.dist

---

Error logs: `x86_64-linux`

stuntrally
<pre>      |                                                           ^~~~~~~~~~~~
/nix/store/iijp6lasnaszvcpdj5k2m9a9w5dgmclw-mygui-3.4.3/include/MYGUI/MyGUI_Delegate.h:331:23: note: declared here
  331 |                 using CMultiDelegate1 MYGUI_OBSOLETE("use : MyGUI::delegates::MultiDelegate") = MultiDelegate<Args...>;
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
make[2]: *** [source/CMakeFiles/stuntrally.dir/build.make:208: source/CMakeFiles/stuntrally.dir/ogre/CHud.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:322: source/CMakeFiles/stuntrally.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
