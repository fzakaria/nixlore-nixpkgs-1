From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoho-mail-desktop: init at 1.7.1
Date: Fri, 24 Oct 2025 09:29:44 +0000
Message-ID: <364133.rc2459511821@nixpkgs.nixlore.dev>
In-Reply-To: <364133.patch.d03158154119@nixpkgs.nixlore.dev>
References: <364133@nixpkgs.nixlore.dev> <364133.patch.d03158154119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364133#discussion_r2459511821
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zoho-mail-desktop/package.nix b/pkgs/by-name/zo/zoho-mail-desktop/package.nix
> @@ -0,0 +1,55 @@
> +{
> +  lib,
> +  stdenvNoCC,
> +  appimageTools,
> +  fetchurl,
> +}:
> +stdenvNoCC.mkDerivation (finalAttrs: {

```suggestion
  appimageTools,
  fetchurl,
}:
appimageTools.wrapType2 {
```
this could be used directly with a `let` statement so Nix can evaluate it as a derivation. you can look at this package for example:

https://github.com/NixOS/nixpkgs/blob/26c953d16cde6658ab10816ada36fa789869f7a3/pkgs/by-name/tu/tusk/package.nix#L8-L27

you'd need to throw `pname`, `version`, `src`, and `extracted` in there
