From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-fzf-tab: Fix build on darwin
Date: Wed, 29 Nov 2023 07:52:29 +0000
Message-ID: <270631.c1831384362@nixpkgs.nixlore.dev>
In-Reply-To: <270631@nixpkgs.nixlore.dev>
References: <270631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270631#issuecomment-1831384362
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I understand it, the dynamic lib is an optional performance optimisation, and fzf-tab works fine without out (https://github.com/Aloxaf/fzf-tab/#binary-module). (And I have confirmed by testing that it does work without it).

However, I mistakenly assumed that on macos the .so file wouldn't be being used, but on closer inspection it's actually a dylib, and it does get loaded when sourcing the plugin:
```
$ file /nix/store/ayx5fayns349lnd3bas1d98k9045plnh-zsh-fzf-tab-unstable-2023-06-11/share/fzf-tab/modules/Src/aloxaf/fzftab.so
/nix/store/ayx5fayns349lnd3bas1d98k9045plnh-zsh-fzf-tab-unstable-2023-06-11/share/fzf-tab/modules/Src/aloxaf/fzftab.so: Mach-O 64-bit x86_64 bundle, flags:<|DYLDLINK>

$ stat -c '%x' /nix/store/ayx5fayns349lnd3bas1d98k9045plnh-zsh-fzf-tab-unstable-2023-06-11/share/fzf-tab/modules/Src/aloxaf/fzftab.so
2023-11-29 06:53:02.457144711 +0000
```
So although the approach in this PR works, it's not optimal, and we should try to figure out how to get it to build the shared lib again.
