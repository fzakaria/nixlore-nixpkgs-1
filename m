From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: implement a secret vars store in nixpkgs
Date: Fri, 17 Jan 2025 13:05:56 +0000
Message-ID: <370444.rc1920163681@nixpkgs.nixlore.dev>
In-Reply-To: <370444.rc1912459366@nixpkgs.nixlore.dev>
References: <370444@nixpkgs.nixlore.dev> <370444.rc1912459366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370444#discussion_r1920163681
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/vars/options.nix b/nixos/modules/system/vars/options.nix
> @@ -0,0 +1,195 @@
> [...]
> +        A set of generators that can be used to generate files.
> +        Generators are scripts that produce files based on the values of other generators and user input.
> +        Each generator is expected to produce a set of files under a directory.
> +      '';
> +      default = { };
> +      type = lib.types.attrsOf (
> +        lib.types.submodule (generator: {
> +          options = {

I'm not sure if you can override them if there is a simple submodule involved without `attrsOf`. I know `listOf` doesn't always work. I thought it might be nice to have a description for the backend option shown in the documentation but that is probably not necessary.
