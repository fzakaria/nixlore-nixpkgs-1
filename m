From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kstars: 3.7.5 -> 3.7.6
Date: Thu, 01 May 2025 19:45:10 +0000
Message-ID: <395532.rc2070715858@nixpkgs.nixlore.dev>
In-Reply-To: <395532.patch.dca570910c1c@nixpkgs.nixlore.dev>
References: <395532@nixpkgs.nixlore.dev> <395532.patch.dca570910c1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395532#discussion_r2070715858
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ks/kstars/package.nix b/pkgs/by-name/ks/kstars/package.nix
> @@ -53,13 +53,20 @@ in
> [...]
>    src = fetchurl {
>      url = "mirror://kde/stable/kstars/${finalAttrs.version}/kstars-${finalAttrs.version}.tar.xz";
> -    hash = "sha256-L9hyVfdgFlFfM6MyjR4bUa86FHPbVg7xBWPY8YSHUXw=";
> +    hash = "sha256-6hwWMmAGKJmldL8eTLQzzBsumk5thFoqGvm2dWk0Jpo=";
>    };
>  
> +  patches = [
> +    (fetchpatch {

This fails eval on master, `fetchpatch` is not defined. Seems to have been removed in the meantime (?)
