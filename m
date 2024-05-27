From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polkit_gnome: move to pkgs/by-name, use finalAttrs
Date: Mon, 27 May 2024 14:11:34 +0000
Message-ID: <315057.rc1616107020@nixpkgs.nixlore.dev>
In-Reply-To: <315057.patch.8d221c022f51@nixpkgs.nixlore.dev>
References: <315057@nixpkgs.nixlore.dev> <315057.patch.8d221c022f51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315057#discussion_r1616107020
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polkit_gnome/package.nix b/pkgs/by-name/po/polkit_gnome/package.nix
> @@ -1,20 +1,22 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "polkit-gnome";
>    version = "0.105";
>  
>    src = fetchurl {
> -    url = "mirror://gnome/sources/polkit-gnome/${version}/${pname}-${version}.tar.xz";
> -    sha256 = "0sckmcbxyj6sbrnfc5p5lnw27ccghsid6v6wxq09mgxqcd4lk10p";
> +    url = "mirror://gnome/sources/polkit-gnome/${finalAttrs.version}/${finalAttrs.pname}-${finalAttrs.version}.tar.xz";

```suggestion
    url = "mirror://gnome/sources/polkit-gnome/${finalAttrs.version}/polkit-gnome-${finalAttrs.version}.tar.xz";
```

`finalAttrs.pname` is almost always incorrect to use; see #277994.
The only exception would be builders such as `buildFHSEnv` that rely on `pname` to construct certain paths (but I don't believe that builder specifically even supports `finalAttrs` yet).
