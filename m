From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcap: use correct cross golang cross compiler
Date: Mon, 13 Jan 2025 22:23:36 +0000
Message-ID: <373364.c2588347969@nixpkgs.nixlore.dev>
In-Reply-To: <373364@nixpkgs.nixlore.dev>
References: <373364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373364#issuecomment-2588347969
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can't repro at 64ec158ea86f53e3d4e5807e5e4d0b16d95a1b1a (2025-01-11; the last change to nixpkgs' libcap package, AFAICT). `nix-build -A pkgsCross.aarch64-multiplatform.buildPackages.openssl` gives `/nix/store/06yyjn0k8gircalis7sv68w3c2nsxqbp-openssh-9.9p1`.

anyway, splicing _should_ work such that when `go` is in `nativeBuildInputs` the derivation is actually given `pkgsBuildHost.go`: https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/make-derivation.nix#L346

will try bumping my staging branch, but if you've got more specific repro instructions that'll help too ☺
