From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustup: addressing a series of issues encountered while using Rust's self-contained `ld.lld`
Date: Fri, 07 Jun 2024 12:32:03 +0000
Message-ID: <314268.rc1631133729@nixpkgs.nixlore.dev>
In-Reply-To: <314268.patch.198d71292ffa@nixpkgs.nixlore.dev>
References: <314268@nixpkgs.nixlore.dev> <314268.patch.198d71292ffa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314268#discussion_r1631133729
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/rustup/default.nix b/pkgs/development/tools/rust/rustup/default.nix
> @@ -96,8 +102,23 @@ rustPlatform.buildRustPackage rec {
>      # Note: fish completion script is not supported.
>      $out/bin/rustup completions bash cargo > "$out/share/bash-completion/completions/cargo"
>      $out/bin/rustup completions zsh cargo >  "$out/share/zsh/site-functions/_cargo"
> +
> +    # add a wrapper script for ld.lld
> +    mkdir -p $out/nix-support
> +    substituteAll ${path + "/pkgs/build-support/wrapper-common/utils.bash"} $out/nix-support/utils.bash

We shouldn't reference `path` in nixpkgs as this will cause to create a copy of the nixpkgs source tree when evaluating this, which is quite expensive. Please use a relative path here.
