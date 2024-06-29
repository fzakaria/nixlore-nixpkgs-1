From: "CaptainJawZ" <CaptainJawZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] shiori: 1.5.5 -> 1.7.0
Date: Sat, 29 Jun 2024 21:37:03 +0000
Message-ID: <307123.rc1660004019@nixpkgs.nixlore.dev>
In-Reply-To: <307123.rc1650441121@nixpkgs.nixlore.dev>
References: <307123@nixpkgs.nixlore.dev> <307123.rc1650441121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307123#discussion_r1660004019
X-GitHub-Login: CaptainJawZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/shiori.nix b/nixos/modules/services/web-apps/shiori.nix
> @@ -31,6 +31,20 @@ in {
> [...]
>        };
> +
> +      httpSecretKey = mkOption {
> +        type = types.str;
> +        example = "SuperSecretPassword";
> +        description =
> +          "When empty all sessions will be invalidated on server restart";
> +      };

I changed httpSecretKey in favor for environmentFile, this way the user can not only set up this environment key variable themselves (which is optional) but also, whichever other keys they decide to, linked to the documentation on the description, and implemented your null as unset suggestion! for everything except listen address, that one has to be "" for the default to trigger.
