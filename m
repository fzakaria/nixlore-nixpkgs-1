From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] katriawm: add updateScript
Date: Mon, 13 May 2024 00:57:16 +0000
Message-ID: <311209.rc1597768278@nixpkgs.nixlore.dev>
In-Reply-To: <311209.rc1597760141@nixpkgs.nixlore.dev>
References: <311209@nixpkgs.nixlore.dev> <311209.rc1597760141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311209#discussion_r1597768278
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/katriawm/package.nix b/pkgs/by-name/ka/katriawm/package.nix
> @@ -16,21 +18,22 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    "out"
> +    "man"
> +  ];
>  
>    strictDeps = true;
>  
> -  makeFlags = [ "-C" "src" ];
> +  makeFlags = [ "-Csrc" ];

Initially I've coupled them for an aesthetic reason: I believe, `-C` and `src` should belong to the same line, and `nixfmt-rfc-styles` spreads them in two lines.

Reverted.
