From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix lima vz support by forcing Apple SDK 15 usage
Date: Fri, 08 Nov 2024 20:36:46 +0000
Message-ID: <354552.c2465708651@nixpkgs.nixlore.dev>
In-Reply-To: <354552@nixpkgs.nixlore.dev>
References: <354552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354552#issuecomment-2465708651
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Why not `nativeBuildInputs`? I guess `apple-sdk` does not apply to non `darwin` platforms.

`nativeBuildInputs` are for tools that run during the build. We want to override SDK for the host platform.

> * If `qemu` default build is stuck at `apple_sdk` 11 they might have a reason, right? Which means an override will fix this package that needs the newer SDK and to use `vz` rather than only have the option of `qemu` as a VM. On the other hand, if they are stuck with 11 it might mean that `qemu` nix package might not work without further effort on a newer SDK.

It’s actually using 12.3, and the reason is just that we had no newer SDKs available until recently. Though I wasn’t aware that QEMU could make use of any features that aren’t available on the 12.3 SDK? But I could be wrong.
