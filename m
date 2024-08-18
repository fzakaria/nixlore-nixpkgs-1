From: "s0me1newithhand7s" <s0me1newithhand7s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _64gram: 1.1.31 -> 1.1.34 and disable self update
Date: Sun, 18 Aug 2024 21:12:35 +0000
Message-ID: <335448.c2295391959@nixpkgs.nixlore.dev>
In-Reply-To: <335448@nixpkgs.nixlore.dev>
References: <335448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335448#issuecomment-2295391959
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```Shell
╭──╴ on NixOS 24.11.0 ❄️  
┆ nixpkgs 
╰─> nix run nixpkgs#nixpkgs-review -- pr 335448 --eval ofborg
```
got
```Shell
━ 1 Errors: 
┃ error: builder for '/nix/store/j781gfmrxqljmmpbk3di2c224yrzn0pn-64gram-1.1.34.drv' failed with exit code 1;
┃        last 10 log lines:
┃        > [1101/1513] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/dialogs/dialogs_inner_widget.cpp.o
┃        > [1102/1513] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/history/view/controls/history_view_compose_search.cpp.o
┃        > [1103/1513] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/history/view/controls/history_view_voice_record_bar.cpp.o
┃        > [1104/1513] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/dialogs/dialogs_widget.cpp.o
┃        > /build/source/Telegram/SourceFiles/dialogs/dialogs_widget.cpp: In lambda function:
┃        > /build/source/Telegram/SourceFiles/dialogs/dialogs_widget.cpp:830:28: warning: variable 'row' set but not used [-Wunused-but-set-variable]
┃        >   830 |                 const auto row = controller->activeChatEntryCurrent();
┃        >       |                            ^~~
┃        > [1105/1513] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/history/view/controls/history_view_compose_controls.cpp.o
┃        > ninja: build stopped: subcommand failed.
┃        For full logs, run 'nix log /nix/store/j781gfmrxqljmmpbk3di2c224yrzn0pn-64gram-1.1.34.drv'.
```
seems like telegram-side issue?
