From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.watchdog: fix build
Date: Sun, 23 Mar 2025 17:28:44 +0000
Message-ID: <391331.c2746324987@nixpkgs.nixlore.dev>
In-Reply-To: <391331@nixpkgs.nixlore.dev>
References: <391331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391331#issuecomment-2746324987
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not super convinced we should manually manage ulimits like that in a derivation.

Without this commit applied:

```
$ grep -r 'ulimit -n' pkgs | wc -l
16
```

Most of those are also in `preCheck`s, so fixes like this is quite common.

In fact, this is the most common usage of `ulimit` calls in Nixpkgs overall.

> This is absolutely your environment putting constraints on the build sandbox. Can't you simply lift the fd limits or use `NIX_REMOTE=daemon` instead?

I could, but I don't think I should be lifting limits I did not add.

My environment is the default environment of all non-NixOS systems and when using Nix from under root on NixOS.

Requiring such changes would imply that, on any similar system (which is probably most of them), when this packages is not available from Hydra, or when using Nix with substituters disabled, a huge chunk of Nixpkgs will become unbuildable without adding special sauce lines to `limits.conf` and rebooting first.

I would not expect such to be the default behaviour.
