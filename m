From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs cross compiling for raspberry pi armv6l
Date: Wed, 17 Jul 2024 01:07:57 +0000
Message-ID: <319036.c2232108373@nixpkgs.nixlore.dev>
In-Reply-To: <319036@nixpkgs.nixlore.dev>
References: <319036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319036#issuecomment-2232108373
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, for some reason `raspberryPi` is defined as `gcc.fpu = "vfp"`  instead of `vfpv2` in Nixpkgs.

https://wiki.debian.org/RaspberryPi#:~:text=The%20CPU%20in%20the%20Raspberry%20Pi,VFP2%29

I don’t think Node.js supports (armv6, vfp) combination (see https://github.com/nodejs/node/issues/44357).

I’m not familiar with Raspberry Pi hardware, but if it supports `vfpv2`, I think it makes sense to update the platform preset:
https://github.com/NixOS/nixpkgs/blob/43d306e7db4f7e8914de693a2d7c223f38c0a8f7/lib/systems/platforms.nix#L205
