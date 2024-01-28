From: "eryngion" <eryngion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bcachefs-tools fails to cross-compile
Date: Sun, 28 Jan 2024 05:53:44 +0000
Message-ID: <283926.c1913463589@nixpkgs.nixlore.dev>
In-Reply-To: <283926@nixpkgs.nixlore.dev>
References: <283926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283926#issuecomment-1913463589
X-GitHub-Login: eryngion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And after that we need to pass something like
```Nix
"-j $(NIX_BUILD_CORES) --target ${stdenv.hostPlatform.rust.rustcTargetSpec}"
```
to cargo (or maybe directly to rustc?) somewhere. And we're spoiled for choice here: from `CARGO_TOOLCHAIN` in the Makefile to `CARGO_BUILD_JOBS` and `CARGO_BUILD_TARGET` env variables to maybe even `NIX_RUSTFLAGS`.
