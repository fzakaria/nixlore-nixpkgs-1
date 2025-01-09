From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwacom: Fix libwacom-show-stylus
Date: Thu, 09 Jan 2025 14:56:17 +0000
Message-ID: <372392.rc1908959617@nixpkgs.nixlore.dev>
In-Reply-To: <372392.patch.2058f5d09c23@nixpkgs.nixlore.dev>
References: <372392@nixpkgs.nixlore.dev> <372392.patch.2058f5d09c23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372392#discussion_r1908959617
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libwacom/package.nix b/pkgs/by-name/li/libwacom/package.nix
> @@ -37,14 +37,18 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      udev
>      libevdev
>      libgudev
> +    (python3.withPackages (pp: with pp; [
> +      pp.libevdev
> +      pp.pyudev
> +    ]))
> +

```suggestion
```
