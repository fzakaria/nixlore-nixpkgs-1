From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: implement a secret vars store in nixpkgs
Date: Sun, 26 Jan 2025 10:48:38 +0000
Message-ID: <370444.rc1929717369@nixpkgs.nixlore.dev>
In-Reply-To: <370444.patch.e8a6fef87516@nixpkgs.nixlore.dev>
References: <370444@nixpkgs.nixlore.dev> <370444.patch.e8a6fef87516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370444#discussion_r1929717369
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/vars/options.nix b/nixos/modules/system/vars/options.nix
> @@ -0,0 +1,184 @@
> [...]
> +                The script will be run with the following environment variables:
> +                  - $in: The directory containing the output values of all declared dependencies
> +                  - $out: The output directory to put the generated files
> +                  - $prompts: The directory containing the prompted values as files
> +                The script should produce the files specified in the 'files' attribute under $out.
> +              '';
> +              type = lib.types.either lib.types.str lib.types.path;
> +              default = "";

This seems like an odd default. Should we set it to `null` to help people remember to actually define a script?
