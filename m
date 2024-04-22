From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Sui
Date: Mon, 22 Apr 2024 21:15:02 +0000
Message-ID: <303467.c2070964921@nixpkgs.nixlore.dev>
In-Reply-To: <303467@nixpkgs.nixlore.dev>
References: <303467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303467#issuecomment-2070964921
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAICT the issue is the following:

There's this line in the definition of `cargo-vendor-dir`
https://github.com/NixOS/nixpkgs/blob/2a7a80ac27f403e10c1bdbd7cab3a1653a33816b/pkgs/build-support/rust/import-cargo-lock.nix#L250
which symlinks the cargo dependencies to the right place.
However, because there are 2 different `tokio-macros` dependencies with the `2.2.0` version, it will try to create the symlink twice:
- the first iteration does what is expected, creating a symlink
- the second iteration tries to create the symlink inside of the previously created symlink, which we can't do, because that's a different store path. This causes the error.

I think this is pretty similar to the problem mentioned here: https://github.com/NixOS/nixpkgs/issues/183344
