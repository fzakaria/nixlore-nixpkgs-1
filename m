From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Fix path used by run0
Date: Sun, 22 Sep 2024 18:17:25 +0000
Message-ID: <343556.c2366901689@nixpkgs.nixlore.dev>
In-Reply-To: <343556@nixpkgs.nixlore.dev>
References: <343556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343556#issuecomment-2366901689
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you saying that this is the correct behavior, and we shouldn't make a change? I can understand the point of view but it does bother me that I wouldn't be able to use `run0` quite as simply as on another distro (`run0 --setenv PATH` is slightly annoying to type).

I am not sure. We should probably do some research / ask upstream on why run0 doesn't propagate `$PATH`, but sudo (without `-i`) does. Maybe setting a hardcoded list was a design choice?

> Is the issue with hardcoding `git` in `nixos-rebuild` the increased closure size? In that case perhaps a parameter to the derivation to enable it would work.

Uh, people have custom flavours of git, git credential helpers, smudge filters, ssh with and without kerberos support, ... It's probably gonna break someones' usecase by changing it. It'd probably be nicer if Nix wouldn't need to shell out to git and use libgit instead, but that's the current state of things, so 🤷
