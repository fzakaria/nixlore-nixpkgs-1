From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mono: remove llvm build
Date: Sun, 30 Mar 2025 16:04:35 +0000
Message-ID: <391966.c2764627294@nixpkgs.nixlore.dev>
In-Reply-To: <391966@nixpkgs.nixlore.dev>
References: <391966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391966#issuecomment-2764627294
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage I believe this lines up with existing failures.

- mono4 fails on [x86_64-darwin](https://hydra.nixos.org/build/293218804)
- mono5 fails on [aarch64-linux](https://hydra.nixos.org/build/293039227) and [x86_64-darwin](https://hydra.nixos.org/build/293218807)

All other builds are successful.
As the only change in this PR is a replacement of `substituteInPlace --replace` with `substituteInPlace --replace-fail` in `generic.nix`, which is only consumed by `mono{4, 5, 6}.nix`, this means that these changes should not affect whether other packages compile or not.
