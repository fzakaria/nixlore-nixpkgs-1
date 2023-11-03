From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: allow functional declaration within withPackages
Date: Fri, 03 Nov 2023 05:57:11 +0000
Message-ID: <264292.rc1381185004@nixpkgs.nixlore.dev>
In-Reply-To: <264292.rc1381177902@nixpkgs.nixlore.dev>
References: <264292@nixpkgs.nixlore.dev> <264292.rc1381177902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264292#discussion_r1381185004
X-GitHub-Login: the-furry-hubofeverything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -92,6 +92,7 @@ mapAliases ({
>    bird2 = bird; # Added 2022-02-21
>    bitwig-studio1 = throw "bitwig-studio1 has been removed, you can upgrade to 'bitwig-studio'"; # Added 2023-01-03
>    bitwig-studio2 = throw "bitwig-studio2 has been removed, you can upgrade to 'bitwig-studio'"; # Added 2023-01-03
> +  blender-with-packages = args: lib.warn "blender-with-packages is deprecated in favor of blender.withPackages, which behaves similarly to python3.withPackages" (blender.withPackages (_: args.packages)).overrideAttrs (lib.optionalAttrs (args ? name) { pname = "blender-" + args.name; }); # Added 2023-10-30

> Definitely more readable, yeah. Also, I'd probably drop the `python3.withPackages` bit entirely and just provide an example - something like "...deprecated in favor of `blender.withPackages`, e.g. `blender.withPackages(ps: [ ps.honk ])`"

I just feel iffy about referring to a specific package for a general example
