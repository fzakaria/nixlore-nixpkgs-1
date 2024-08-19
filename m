From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] compressDrv and compressDrvWeb follow up
Date: Mon, 19 Aug 2024 11:25:17 +0000
Message-ID: <332752.rc1721641186@nixpkgs.nixlore.dev>
In-Reply-To: <332752.rc1711792518@nixpkgs.nixlore.dev>
References: <332752@nixpkgs.nixlore.dev> <332752.rc1711792518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332752#discussion_r1721641186
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/compress-drv/default.nix b/pkgs/build-support/compress-drv/default.nix
> @@ -65,14 +73,22 @@ let
> [...]
> -  (cd $out; ${xorg.lndir}/bin/lndir ${drv})
> +runCommand "${drv.name}-compressed"
> +  (
> +    {
> +      nativeBuildInputs = [ xorg.lndir ];
> +    }
> +    // (lib.optionalAttrs (drv ? pname) { inherit (drv) pname; })
> +    // (lib.optionalAttrs (drv ? version) { inherit (drv) version; })

That is used here:

https://github.com/NixOS/nixpkgs/blob/b46afe538da7262ce53b9f32b4a5c4d715d79801/nixos/modules/services/web-apps/nextcloud.nix#L850-L854

and I do the following in my config.

```
services.nextcloud.package = pkgs.compressDrvWeb pkgs.nextcloud29 {
  extraFindOperands = ''-not -iregex ".*(\/apps\/.*\/l10n\/).*"'';
};
```
