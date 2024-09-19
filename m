From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installer: only use squashfs threads=multi on supported kernels
Date: Thu, 19 Sep 2024 00:54:48 +0000
Message-ID: <342905.c2359696268@nixpkgs.nixlore.dev>
In-Reply-To: <342905@nixpkgs.nixlore.dev>
References: <342905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342905#issuecomment-2359696268
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK there isn't a trivial way to test for the KConfig option directly. While there is `system.requiredKernelConfig` the assertions to enforce it are [disabled](https://github.com/NixOS/nixpkgs/blob/a532aa909067485cb35a0b3eedbe3f2150982b0d/nixos/modules/system/boot/kernel.nix#L430) for nixpkgs kernels anway. Even if it's enabled it only allows for causing an assertion (eval) failure rather than gracefully enabling or disabling features based on kernel support.
