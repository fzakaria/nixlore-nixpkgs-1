From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide/pkgs: remove `with lib;`, part 2
Date: Tue, 10 Jun 2025 19:11:25 +0000
Message-ID: <335232.rc2138604344@nixpkgs.nixlore.dev>
In-Reply-To: <335232.patch.1f6ce17b6d6e@nixpkgs.nixlore.dev>
References: <335232@nixpkgs.nixlore.dev> <335232.patch.1f6ce17b6d6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335232#discussion_r2138604344
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -45,9 +45,13 @@ rec {
>  
>    php = (import ./formats/php/default.nix { inherit lib pkgs; }).format;
>  
> +  inherit (lib) mkOptionType;
> +  inherit (lib.types) nullOr oneOf coercedTo listOf nonEmptyListOf attrsOf either;
> +  inherit (lib.types) bool int float str path;

@philiptaron was it intentional that these are inherited into the public/final `pkgs.formats` attrset?

I assume these should've been inherited into a `let in` block instead of directly into the `rec {` attrset.
