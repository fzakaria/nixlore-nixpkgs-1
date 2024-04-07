From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dwarf-fortress: update to 50
Date: Sun, 07 Apr 2024 06:17:33 +0000
Message-ID: <300402.rc1554824928@nixpkgs.nixlore.dev>
In-Reply-To: <300402.rc1554561347@nixpkgs.nixlore.dev>
References: <300402@nixpkgs.nixlore.dev> <300402.rc1554561347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300402#discussion_r1554824928
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dwarf-fortress/wrapper/default.nix b/pkgs/games/dwarf-fortress/wrapper/default.nix
> @@ -31,10 +31,12 @@
> [...]
>  
>  let
> -  dfhack_ = dfhack.override {
> +  dfhack' = dfhack.override {
>      inherit enableStoneSense;
>    };
>  
> +  enableTWBT' = enableTWBT && (twbt != null);

TWBT doesn't even compile for version 50, and it's not needed anyway, so we shouldn't put it in the wrapper. I've improved the condition to check for the dfVersion as a passthru.
