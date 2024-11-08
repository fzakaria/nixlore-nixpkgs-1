From: "josvazg" <josvazg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix lima vz support by forcing Apple SDK 15 usage
Date: Fri, 08 Nov 2024 20:22:22 +0000
Message-ID: <354552.c2465690318@nixpkgs.nixlore.dev>
In-Reply-To: <354552@nixpkgs.nixlore.dev>
References: <354552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354552#issuecomment-2465690318
X-GitHub-Login: josvazg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You want `buildInputs` , not `nativeBuildInputs`.
> 
> If the SDK version QEMU is built with matters, it should be changed in the QEMU package rather than overridden here.

Thanks for the help and guidance? a few questions:

- Why not `nativeBuildInputs`? I guess `apple-sdk` does not apply to non `darwin` platforms.

- If `qemu` default build is stuck at `apple_sdk` 11 they might have a reason, right? Which means an override will fix this package that needs the newer SDK and to use `vz` rather than only have the option of `qemu` as a VM. On the other hand, if they are stuck with 11 it might mean that `qemu` nix package might not work without further effort on a newer SDK.

This can get into a deep rabbit hole.
