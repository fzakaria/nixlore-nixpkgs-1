From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/glitchtip: add nginx options
Date: Sun, 13 Jul 2025 21:57:28 +0000
Message-ID: <421466.rc2203535611@nixpkgs.nixlore.dev>
In-Reply-To: <421466.patch.d3044f8b449a@nixpkgs.nixlore.dev>
References: <421466@nixpkgs.nixlore.dev> <421466.patch.d3044f8b449a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421466#discussion_r2203535611
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/glitchtip.nix b/nixos/modules/services/web-apps/glitchtip.nix
> @@ -131,6 +137,24 @@ in
>          '';
>        };
>  
> +      nginx = {
> +        createLocally = lib.mkOption {
> +          type = lib.types.bool;
> +          default = true;

This would be a breaking change for those who don't already use nginx as a reverse proxy on the same host, so I think this should default to `false`. Looks like this would also be more consistent with other modules.


```suggestion
          default = false;
```

Perhaps just use `lib.mkEnableOption` here...
