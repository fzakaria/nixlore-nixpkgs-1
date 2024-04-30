From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gonic: enable on darwin
Date: Tue, 30 Apr 2024 16:01:57 +0000
Message-ID: <307801.rc1585109126@nixpkgs.nixlore.dev>
In-Reply-To: <307801.patch.cf7dfc8f0688@nixpkgs.nixlore.dev>
References: <307801@nixpkgs.nixlore.dev> <307801.patch.cf7dfc8f0688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307801#discussion_r1585109126
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gonic/default.nix b/pkgs/servers/gonic/default.nix
> @@ -55,7 +55,7 @@ buildGoModule rec {
>      description = "Music streaming server / subsonic server API implementation";
>      license = lib.licenses.gpl3Plus;
>      maintainers = with lib.maintainers; [ autrimpo ];
> -    platforms = lib.platforms.linux;
> +    platforms = lib.platforms.unix;

```suggestion
```
I don't think we need to limit the platforms to unix.
If not set, the default value is used.
https://github.com/NixOS/nixpkgs/blob/d8e31f66170f106c559e7021f1dfcc71b58fab94/pkgs/build-support/go/module.nix#L310-L313
