From: "grahamnorris" <grahamnorris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flashgbx: init at 3.37
Date: Sat, 02 Mar 2024 09:04:59 +0000
Message-ID: <291763.rc1509925366@nixpkgs.nixlore.dev>
In-Reply-To: <291763.rc1508296419@nixpkgs.nixlore.dev>
References: <291763@nixpkgs.nixlore.dev> <291763.rc1508296419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291763#discussion_r1509925366
X-GitHub-Login: grahamnorris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flashgbx/package.nix b/pkgs/by-name/fl/flashgbx/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +      categories = [ "Utility" ];
> +    };
> +  in builtins.map makeDesktopItem [
> +    common
> +    (common // {
> +      name = "${common.name}";
> +      exec = "${common.exec}";
> +    })

Thanks for pointing this out. This was a remnant from the example I started from. I have now looked at a few other examples of `makeDesktopItem` and adapted the code, removing the mapping.
