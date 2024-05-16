From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] hareHook: init
Date: Thu, 16 May 2024 23:43:11 +0000
Message-ID: <295155.c2116382176@nixpkgs.nixlore.dev>
In-Reply-To: <295155@nixpkgs.nixlore.dev>
References: <295155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295155#issuecomment-2116382176
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@uninsane, @starzation, I've been testing a `hareHook` package on [this fork](https://github.com/onemoresuza/nixpkgs/tree/hareHookPkg).

It uses @uninsane's suggestion of having a hare wrapper, which passes the value of `NIX_HAREFLAGS` to the hare binary, while also allowing passing any other arguments to it. Moreover, as also suggested by @uninsane, it implements a `hareBuildType`, which can either be `release` (the default when not set or empty) or `debug` (which compiles the binary with the debug module enabled).

I've also patched `haredoc`, `treecat`, `bonsai`, `hare-compress` and `hare-png` to make use of it and tested both its native (x86_64) and cross compilation (aarch64 and riscv64) and they both work. I've chosen those packages since they seem to be representative of the current Hare ecosystem on nixpkgs:

1. `haredoc` is built using the `hare` command directly;
2. `treecat` uses `haredo`;
3. `bonsai` uses `make`;
4. `hare-compress` is a library; and
5. `hare-png` is a library with propagated build inputs.

If you're okay with its implementation, I could drop the current commits of this PR and bring the ones from the aforementioned fork to it.

What do you think?
