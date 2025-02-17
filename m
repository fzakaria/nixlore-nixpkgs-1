From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flatpak: fix static
Date: Mon, 17 Feb 2025 10:45:44 +0000
Message-ID: <382627.rc1958015990@nixpkgs.nixlore.dev>
In-Reply-To: <382627.rc1957383837@nixpkgs.nixlore.dev>
References: <382627@nixpkgs.nixlore.dev> <382627.rc1957383837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382627#discussion_r1958015990
X-GitHub-Login: alyssais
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

I've changed it back because using `finalAttrs.finalPackage.doCheck` in `outputs` causes an infinite recursion, which is presumably why it was done that way in the first place.
