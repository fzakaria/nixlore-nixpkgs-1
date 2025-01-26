From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: implement a secret vars store in nixpkgs
Date: Sun, 26 Jan 2025 11:19:59 +0000
Message-ID: <370444.rc1929722613@nixpkgs.nixlore.dev>
In-Reply-To: <370444.patch.e8a6fef87516@nixpkgs.nixlore.dev>
References: <370444@nixpkgs.nixlore.dev> <370444.patch.e8a6fef87516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370444#discussion_r1929722613
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/vars/options.nix b/nixos/modules/system/vars/options.nix
> @@ -0,0 +1,184 @@
> [...]
> +        Each generator is expected to produce a set of files under a directory.
> +      '';
> +      default = { };
> +      type = lib.types.attrsOf (
> +        lib.types.submodule (generator: {
> +          options = {
> +            name = lib.mkOption {
> +              type = lib.types.str;

These generator names are used to generate paths on disk, right? For example: `/etc/vars/secret/${generator.name}/api_token`. We should require that it's a "filesystem safe" name (that is, doesn't have stuff like `..`, `/`, etc in it). I don't know if nixpkgs has a pre-existing type for that. I guess it would be something like `lib.types.strMatching "[A-Za-z0-9-_.]"` (probably more characters I'm not thinking off of the top of my head).
