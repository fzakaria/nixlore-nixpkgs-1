From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/meta: add wikiPages attribute
Date: Tue, 29 Oct 2024 00:06:15 +0000
Message-ID: <351969.rc1819912156@nixpkgs.nixlore.dev>
In-Reply-To: <351969.patch.45ce76c01015@nixpkgs.nixlore.dev>
References: <351969@nixpkgs.nixlore.dev> <351969.patch.45ce76c01015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351969#discussion_r1819912156
X-GitHub-Login: h7x4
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

I'd like some discussion here. This implementation currently allows you to add any sort of links, despite being meant for `wiki.nixos.org`. Is this something we'd like to constrain, either by having people write `NixOS` for `https://wiki.nixos.org/wiki/NixOS` or by asserting the `https://wiki.nixos.org/wiki/` prefix?. Or is the ability to add arbitrary links considered a feature?
