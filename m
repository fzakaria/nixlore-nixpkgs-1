From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/meta: add wikiPages attribute
Date: Sat, 02 Nov 2024 08:26:22 +0000
Message-ID: <351969.rc1826525533@nixpkgs.nixlore.dev>
In-Reply-To: <351969.rc1819912156@nixpkgs.nixlore.dev>
References: <351969@nixpkgs.nixlore.dev> <351969.rc1819912156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351969#discussion_r1826525533
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/meta.nix b/nixos/modules/misc/meta.nix
> @@ -44,6 +53,19 @@ in
> [...]
>        };
>  
> +      wikiPages = mkOption {
> +        type = moduleListOf types.str;
> +        internal = true;
> +        default = [];
> +        example = [
> +          "https://wiki.nixos.org/wiki/NixOS"

IMO it’s a good idea to only allow paths to the wiki. Allowing to add arbitrary links would permit to add links to the unofficial wiki or even personal blogs/websites. I don’t think we want that.
