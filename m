From: "mkoby" <mkoby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bitwarden-cli
Date: Tue, 15 Apr 2025 19:31:45 +0000
Message-ID: <339576.c2807272477@nixpkgs.nixlore.dev>
In-Reply-To: <339576@nixpkgs.nixlore.dev>
References: <339576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339576#issuecomment-2807272477
X-GitHub-Login: mkoby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to still be happening with `bitwarden-cli-2025.03` and the suggested fix of using an overlay doesn't seem to work for me.

> The simple fix is to create an overlay to use llvm 18 and cc 18:
> `nixpkgs.overlays = [ (final: prev: { bitwarden-cli = prev.bitwarden-cli.overrideAttrs (oldAttrs: { nativeBuildInputs = (oldAttrs.nativeBuildInputs or [ ]) ++ [ prev.llvmPackages_18.stdenv.cc ]; stdenv = prev.llvmPackages_18.stdenv; }); }) ];`

It is definitely breaking because of the `error: implicit instantiation of undefined template 'std::char_traits<unsigned char>'` error as that's what pops up.

Editing to mention that I'm on MacOS and using nix-darwin, however I don't think that matters much here as the package info says that's supported.
