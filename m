From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] compressDrv and compressDrvWeb follow up
Date: Wed, 07 Aug 2024 14:42:41 +0000
Message-ID: <332752.rc1707153815@nixpkgs.nixlore.dev>
In-Reply-To: <332752.rc1705891165@nixpkgs.nixlore.dev>
References: <332752@nixpkgs.nixlore.dev> <332752.rc1705891165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332752#discussion_r1707153815
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/compress-drv/default.nix b/pkgs/build-support/compress-drv/default.nix
> @@ -51,7 +51,11 @@
>    :::
>  */
>  drv:
> -{ formats, compressors }:
> +{
> +  formats,
> +  compressors,
> +  extraArgs ? "",

that's what I am using right now

```
package = pkgs.compressDrvWeb pkgs.nextcloud29 {
  excludePatterns = [ ".*(\/apps\/.*\/l10n\/).*" ];
};
```
