From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains: Add Minecraft plugins
Date: Thu, 14 Dec 2023 05:55:35 +0000
Message-ID: <274006.c1855188955@nixpkgs.nixlore.dev>
In-Reply-To: <274006@nixpkgs.nixlore.dev>
References: <274006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274006#issuecomment-1855188955
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased, update commit is no longer needed.

> for testing you would want something like `nix build --expr 'let pkgs = import ./. {}; in pkgs.jetbrains.plugins.addPlugins pkgs.jetbrains.idea-community [ "minecraft-development" ]' --impure`

Thanks, that was what I was looking for :+1: 

> I think the reason that it's building the system version instead of the nixpkgs version is that you're building with non-flakes without modifying `$NIX_PATH`

I had a similar thought at first, assuming my `NIX_PATH` was leaking into the wrapper scripts and the wrong binary was run. For simplicity, I temporarily removed `idea-community` from my system and tried again, but 2023.2.2 is _still_ run, even when building using `nix build .#jetbrains.idea-community`. Other builds such as `idea-ultimate` work as expected (though I can't test these plugins without a jetbrains license).

Starting to think this isn't an issue on my end... Running `git blame` on [source/default.nix](https://github.com/NixOS/nixpkgs/blob/3e2b9bd399e39ab53d161253734c641d6a27fa55/pkgs/applications/editors/jetbrains/source/default.nix) shows it's not changed since 3b53d2b1378e9, despite other PRs "updating" jetbrains since... Scanning through your [README](https://github.com/nixos/nixpkgs/tree/master/pkgs/applications/editors/jetbrains#how-to-update-stuff), it seems that might be the problem?

EDIT: `cat result/idea-community/build.txt` prints `IC-232.9921.47` which is a [2023.2.2 build](https://youtrack.jetbrains.com/articles/IDEA-A-2100661673/IntelliJ-IDEA-2023.2.2-232.9921.47-build-Release-Notes). While `grep -Eo "idea-community[^/ ]+" result/bin/idea-community` prints `idea-community-2023.3.1`. I can only conclude the 2023.3.1 nix package is actually packaging intellij 2023.2.2 :joy: 

EDIT2: Attempted to update the source builds in #274163, but didn't get very far before hitting errors.
