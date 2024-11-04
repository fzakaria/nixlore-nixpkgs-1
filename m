From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yalc: migrate from nodePackages
Date: Mon, 04 Nov 2024 04:04:02 +0000
Message-ID: <323301.rc1827166702@nixpkgs.nixlore.dev>
In-Reply-To: <323301.patch.7614e2c62f4a@nixpkgs.nixlore.dev>
References: <323301@nixpkgs.nixlore.dev> <323301.patch.7614e2c62f4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323301#discussion_r1827166702
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yalc/package.nix b/pkgs/by-name/ya/yalc/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  fetchYarnDeps,
> +  nodejs,
> +  yarnBuildHook,
> +  yarnConfigHook,
> +  yarnInstallHook,
> +}:
> +
> +stdenv.mkDerivation rec {

Nitpick: `stdenvNoCC` makes it so you can build this package without pulling in a C compiler.

Another nitpick: We may want to use `finalAttrs` here.

So it would end up looking like this:
```suggestion
stdenvNoCC.mkDerivation finalAttrs: ({
```
(Make sure to change the usage of `src` in `yarnOfflineCache` to `finalAttrs.src`.)
