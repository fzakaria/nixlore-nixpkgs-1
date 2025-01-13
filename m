From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: implement a secret vars store in nixpkgs
Date: Mon, 13 Jan 2025 14:29:49 +0000
Message-ID: <370444.rc1913281985@nixpkgs.nixlore.dev>
In-Reply-To: <370444.rc1912459366@nixpkgs.nixlore.dev>
References: <370444@nixpkgs.nixlore.dev> <370444.rc1912459366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370444#discussion_r1913281985
X-GitHub-Login: lassulus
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

also I don't think we need to use the backendModule here, defining the additional options in a new module should just work? we use the fileModule in that way, because we need to set some values in every file for a specific backend, but this wouldn't be the case here, right?
