From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.libtorch-ffi: Fix the link to libtorch
Date: Sat, 28 Dec 2024 12:21:59 +0000
Message-ID: <367998.rc1898899601@nixpkgs.nixlore.dev>
In-Reply-To: <367998.patch.ca85403559ee@nixpkgs.nixlore.dev>
References: <367998@nixpkgs.nixlore.dev> <367998.patch.ca85403559ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367998#discussion_r1898899601
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -1521,4 +1521,27 @@ self: super: builtins.intersectAttrs super {
> [...]
> +          torch_cpu = pkgs.libtorch-bin;
> +        }));
> +    in overrideCabal (drv: {
> +      version = "2.0.1.1";
> +      sha256 = "0m6gg0z6dc67rxijqycyza197365xf1p71s74a8p4pkc2m2yl6p3";
> +    }) libtorch-ffi-with-dirs;
> +
> +  sysinfo = overrideCabal (orig: {

You can add this override to `configuration-darwin.nix` without the need for a conditional.
