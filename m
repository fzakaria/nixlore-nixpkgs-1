From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: limine
Date: Tue, 10 Sep 2024 11:24:35 +0000
Message-ID: <304746.c2340395540@nixpkgs.nixlore.dev>
In-Reply-To: <304746@nixpkgs.nixlore.dev>
References: <304746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304746#issuecomment-2340395540
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, end users then can do something like `nix build nixpkgs#pkgsCross.aarch64-multiplatform.limine` while being eg. on a `x86_64-darwin` machine and nixpkgs will make sure that the `stdenv` will have a working crosscompiler for `aarch64-linux`.

You can set build flags depending on architecture, this will be a good example https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/libraries/openssl/default.nix#L119-L169

buildPlatform/hostPlatform/targetPlatform might be confusing, there's an explanation here https://ryantm.github.io/nixpkgs/stdenv/cross-compilation/
