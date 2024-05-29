From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't update my system due to a weird bug with `systemd-boot-builder.py`
Date: Wed, 29 May 2024 08:34:20 +0000
Message-ID: <315547.c2136850995@nixpkgs.nixlore.dev>
In-Reply-To: <315547@nixpkgs.nixlore.dev>
References: <315547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315547#issuecomment-2136850995
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I'm on the same nixpkgs revision and didn't have such an issue.

My first reaction would be to run a memory test, random segfaults like this could be due to a dying memory module.

If the memtest comes back clean, I'd look at the core dumps (check with `coredumpctl`) and create an issue in the nix repo including the core dumps.

It seems to me that the actual issue here is that nix is segfaulting on your system, I don't think that anything is wrong with the systemd-boot script here (but since it uses nix, it's expected to crash if nix crashes unexpectedly, not much we can do there).

Are you ok with closing this issue and opening an issue in the nix repo regarding the nix segfaults instead?

Definitely run memtest for a couple of hours before opening such an issue though, to exclude hardware failure.
