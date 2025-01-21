From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umu-launcher: fix overriding umu-launcher-unwrapped arg
Date: Tue, 21 Jan 2025 18:04:59 +0000
Message-ID: <375588.c2605413574@nixpkgs.nixlore.dev>
In-Reply-To: <375588@nixpkgs.nixlore.dev>
References: <375588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375588#issuecomment-2605413574
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's a good reason there is a pkgs argument (pretty sure it's for handling cross-platform stuff correctly), and I doubt this is something we can afford to do.

`callPackage` is _also_ supposed to handle cross-comp scenarios correctly, so I think the benefits of the `pkgs` arg here are more for out-of-tree and nixos-module usage.

This package already directly depends on the umu-launcher-unwrapped from the args, so if depending on inputs from the package's args was an issue, then we're already affected.

It's a far bigger issue that half the package uses umu-launcher-unwrapped from the args and the other half of the package uses a potentially different umu-launcher-unwrapped.
