From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] fctix5 packages and module update
Date: Sun, 03 Aug 2025 01:58:55 +0000
Message-ID: <417815.c3146910608@nixpkgs.nixlore.dev>
In-Reply-To: <417815@nixpkgs.nixlore.dev>
References: <417815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417815#issuecomment-3146910608
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 417815`
Commit: `562fce9b6e9e0ee2b71baadad4f7e40acf9c3315`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- fcitx5-openbangla-keyboard

  :white_check_mark: 25 packages built:

- fcitx5
- fcitx5-anthy
- fcitx5-bamboo
- fcitx5-chewing
- fcitx5-gtk
- fcitx5-gtk.dev
- fcitx5-hangul
- fcitx5-lua
- fcitx5-m17n
- fcitx5-mcbopomofo
- fcitx5-mozc
- fcitx5-mozc-ut
- fcitx5-rime
- fcitx5-skk
- fcitx5-table-extra
- fcitx5-table-other
- kdePackages.fcitx5-chinese-addons (qt6Packages.fcitx5-chinese-addons)
- kdePackages.fcitx5-configtool (qt6Packages.fcitx5-configtool)
- kdePackages.fcitx5-qt (qt6Packages.fcitx5-qt)
- kdePackages.fcitx5-skk-qt (qt6Packages.fcitx5-skk-qt)
- kdePackages.fcitx5-unikey (qt6Packages.fcitx5-unikey)
- kdePackages.fcitx5-with-addons (qt6Packages.fcitx5-with-addons)
- libime
- mlterm
- mlterm-wayland

---

Error logs: `x86_64-linux`

fcitx5-openbangla-keyboard
<pre>      |           ^~~~~~~~~~~~
/build/source/src/engine/fcitx/openbangla.cpp:366:48: error: 'StandardPath' has not been declared
  366 |           StandardPath::global().userDirectory(StandardPath::Type::Data),
      |                                                ^~~~~~~~~~~~
/build/source/src/engine/fcitx/openbangla.cpp: In member function 'virtual void fcitx::OpenBanglaEngine::reloadConfig()':
/build/source/src/engine/fcitx/openbangla.cpp:453:15: error: 'StandardPath' has not been declared
  453 |   auto path = StandardPath::global().locate(StandardPath::Type::Config,
      |               ^~~~~~~~~~~~
/build/source/src/engine/fcitx/openbangla.cpp:453:45: error: 'StandardPath' has not been declared
  453 |   auto path = StandardPath::global().locate(StandardPath::Type::Config,
      |                                             ^~~~~~~~~~~~
/build/source/src/engine/fcitx/openbangla.cpp:464:21: error: 'StandardPath' has not been declared
  464 |   auto configFile = StandardPath::global().open(
      |                     ^~~~~~~~~~~~
/build/source/src/engine/fcitx/openbangla.cpp:465:7: error: 'StandardPath' has not been declared
  465 |       StandardPath::Type::Config, "OpenBangla/Keyboard.conf", O_RDONLY);
      |       ^~~~~~~~~~~~
make[2]: *** [src/engine/fcitx/CMakeFiles/openbangla.dir/build.make:79: src/engine/fcitx/CMakeFiles/openbangla.dir/openbangla.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:342: src/engine/fcitx/CMakeFiles/openbangla.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>
