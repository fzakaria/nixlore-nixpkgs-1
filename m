From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gale: init at 0.4.0
Date: Wed, 22 May 2024 12:15:33 +0000
Message-ID: <313653.rc1609843361@nixpkgs.nixlore.dev>
In-Reply-To: <313653.patch.aea7d962d24e@nixpkgs.nixlore.dev>
References: <313653@nixpkgs.nixlore.dev> <313653.patch.aea7d962d24e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313653#discussion_r1609843361
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gale/default.nix b/pkgs/games/gale/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A client for installing mods for popular Steam games";
> +    homepage = "https://github.com/Kesomannen/gale";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ TestAccount666 ];
> +    mainProgram = "gale";
> +  };

```suggestion
  meta = {
    description = "Lightweight mod manager for Thunderstore ";
    homepage = "https://github.com/Kesomannen/gale";
    license = licenses.gpl3;
    maintainers = with lib.maintainers; [ TestAccount666 ];
    mainProgram = "gale"
    platforms = lib.platforms.linux;
  };
```
`with lib;` is frowned upon for the meta section

I think this description is more appropriate. 

Add platforms so the automation doesn't yell about non-supported platforms. I see they have a mac DMG file in the releases for gale. If you want to update the package to support mac/darwin, feel free! I know nothing about it.
