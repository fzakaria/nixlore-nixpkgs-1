From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pipewire: add configPackages options
Date: Mon, 26 Feb 2024 16:55:13 +0000
Message-ID: <282377.c1964642089@nixpkgs.nixlore.dev>
In-Reply-To: <282377@nixpkgs.nixlore.dev>
References: <282377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282377#issuecomment-1964642089
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `environment.etc` isn't broken, what's broken is declaring a symlink under a path that's already a symlink, e.g. `/etc/pipewire/foo` when `/etc/pipewire` is a symlink to `configPackages`.

Yeah. The link between the two wasn't exactly clear; what I did to diagnose was:

1. `ls -la <parent path that failed>` (in this case, `ls -la /nix/store/518frv5hpih882nkqq3ap4hk369bxmry-etc/etc/pipewire/`)
2. `nix derivation show <symlink target>`
3. Search [NixOS unstable options](https://search.nixos.org/options) for `pipewire.extraConfig` since that was in the derivation name.
4. Click the source link to go to the GitHub page
5. Switch to blame mode
6. Scroll down to find these recently merged changed.

I do wonder what we can do to avoid making a little mess on 23.11 -> 24.05 upgrade for stable folks. Part of the larger "how does upgrade happen" discussion...
