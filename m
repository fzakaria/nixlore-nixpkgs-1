From: "IogaMaster" <IogaMaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: hypridle
Date: Sat, 17 Feb 2024 21:14:24 +0000
Message-ID: <289600.c1950342521@nixpkgs.nixlore.dev>
In-Reply-To: <289600@nixpkgs.nixlore.dev>
References: <289600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289600#issuecomment-1950342521
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is an issue with hypridle currently

Build Log
```
> -- Build files have been written to: /build/source/build
       > cmake: enabled parallel building
       > cmake: enabled parallel installing
       > Running phase: buildPhase
       > build flags: -j8 SHELL=/nix/store/5l50g7kzj7v0rdhshld1vx46rf2k5lf9-bash-5.2p26/bin/bash
       > [ 50%] Building CXX object CMakeFiles/hypridle.dir/src/main.cpp.o
       > [ 50%] Building CXX object CMakeFiles/hypridle.dir/src/core/Hypridle.cpp.o
       > [ 50%] Building CXX object CMakeFiles/hypridle.dir/src/helpers/VarList.cpp.o
       > [ 66%] Building CXX object CMakeFiles/hypridle.dir/src/config/ConfigManager.cpp.o
       > [ 83%] Building C object CMakeFiles/hypridle.dir/protocols/ext-idle-notify-v1-protocol.c.o
       > /build/source/src/config/ConfigManager.cpp: In member function 'Hyprlang::CParseResult CConfigManager::postParse()':
       > /build/source/src/config/ConfigManager.cpp:41:44: error: 'class Hyprlang::CConfig' has no member named 'listKeysForSpecialCategory'
       >    41 |     const auto             KEYS = m_config.listKeysForSpecialCategory("listener");
       >       |                                            ^~~~~~~~~~~~~~~~~~~~~~~~~~
       > /build/source/src/core/Hypridle.cpp: In function 'void spawn(const std::string&)':
       > /build/source/src/core/Hypridle.cpp:126:14: warning: ignoring return value of 'ssize_t write(int, const void*, size_t)' declared with attribute 'warn_unused_result' [-Wunused-result]
       >   126 |         write(socket[1], &grandchild, sizeof(grandchild));
       >       |         ~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > /build/source/src/core/Hypridle.cpp:133:9: warning: ignoring return value of 'ssize_t read(int, void*, size_t)' declared with attribute 'warn_unused_result' [-Wunused-result]
       >   133 |     read(socket[0], &grandchild, sizeof(grandchild));
       >       |     ~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > make[2]: *** [CMakeFiles/hypridle.dir/build.make:76: CMakeFiles/hypridle.dir/src/config/ConfigManager.cpp.o] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > make[1]: *** [CMakeFiles/Makefile2:83: CMakeFiles/hypridle.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2
       For full logs, run 'nix log /nix/store/0niw1dkjqrxpyagj7gzjc9jhcwd2sw63-hypridle-unstable-2024-02-17.drv'.
```
This
```
 > /build/source/src/config/ConfigManager.cpp:41:44: error: 'class Hyprlang::CConfig' has no member named 'listKeysForSpecialCategory'
       >    41 |     const auto             KEYS = m_config.listKeysForSpecialCategory("listener");
       >       |                                            ^~~~~~~~~~~~~~~~~~~~~~~~~~
```
Once this is fixed I can make the pr for hyprlang and hypridle
