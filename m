From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flatpak: fix static
Date: Sun, 16 Feb 2025 18:17:29 +0000
Message-ID: <382627.rc1957383837@nixpkgs.nixlore.dev>
In-Reply-To: <382627.patch.750c376688ff@nixpkgs.nixlore.dev>
References: <382627@nixpkgs.nixlore.dev> <382627.patch.750c376688ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382627#discussion_r1957383837
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flatpak/package.nix b/pkgs/by-name/fl/flatpak/package.nix
> @@ -89,43 +103,53 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  ];
> +      (fetchpatch {
> +        name = "static.patch";
> +        url = "https://github.com/flatpak/flatpak/commit/114c22e814fc28243585915321b8e943471c377f.patch";
> +        hash = "sha256-3JLzG74myBTssXQau0Ei5rpthy93Va7xb2MHRnJ3kaI=";
> +      })
> +    ]
> +    ++ lib.optionals finalAttrs.doCheck [

```suggestion
    ++ lib.optionals finalAttrs.finalPackage.doCheck [
```
This way we can ensure `stdenv.buildPlatform.canExecute stdenv.hostPlatform` is always true
