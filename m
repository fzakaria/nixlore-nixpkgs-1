From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] xppen: init package with nixos module
Date: Mon, 14 Oct 2024 19:47:57 +0000
Message-ID: <285660.c2412083495@nixpkgs.nixlore.dev>
In-Reply-To: <285660@nixpkgs.nixlore.dev>
References: <285660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285660#issuecomment-2412083495
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```shell
> Cannot mix incompatible Qt library (5.15.14) with this library (5.15.12)
> ```

@damiankorcz This is most likely not an issue with the the xppen package in this PR, but rather with Qt packages on NixOS in general.

Personally I don't have this issue and the GUI opens, but this is what I found after doing some research:
- according to https://github.com/NixOS/nixpkgs/issues/37864#issuecomment-516164854, the issue should be fixed by using `wrapQtAppsHook`, but it's already done with xppen so it's not the case
- (temporarily) uninstalling Qt apps and removing them from the nix store worked for some people, see https://discourse.nixos.org/t/migrating-from-plasma5-to-plasma6/40514/3
- people strace'd the problematic Qt apps to find out why is it trying to use different Qt versions https://github.com/NixOS/nixpkgs/issues/30551#issuecomment-337903477

I haven't found a clear answer, but if you really want to test this PR you could try temporarily uninstalling your qt apps (also delete them with nix-collect-garbage) or updating your system to unstable (I assume you're on nixos-24.05 from the 5.15.12 Qt version). Or at this point setting up a nixos-unstable vm seems to be easier.
