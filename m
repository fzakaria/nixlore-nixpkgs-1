From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xsimd: 13.0.0 -> 13.2.0
Date: Fri, 06 Jun 2025 07:49:40 +0000
Message-ID: <414349.rc2131697055@nixpkgs.nixlore.dev>
In-Reply-To: <414349.patch.5326d831ee9b@nixpkgs.nixlore.dev>
References: <414349@nixpkgs.nixlore.dev> <414349.patch.5326d831ee9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414349#discussion_r2131697055
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xs/xsimd/package.nix b/pkgs/by-name/xs/xsimd/package.nix
> @@ -52,19 +39,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    maintainers = with maintainers; [
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [
>        tobim
>        doronbehar
>      ];
> -    platforms = platforms.all;
> +    platforms = lib.platforms.all;

I agree with this change, but it'd be nicer to put it in a separate commits:

```
xsimd: no with lib; in meta
```
