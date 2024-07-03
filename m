From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra: fix xdg-open path
Date: Wed, 03 Jul 2024 03:11:49 +0000
Message-ID: <324179.rc1663416953@nixpkgs.nixlore.dev>
In-Reply-To: <324179.rc1663364586@nixpkgs.nixlore.dev>
References: <324179@nixpkgs.nixlore.dev> <324179.rc1663364586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324179#discussion_r1663416953
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xpra/default.nix b/pkgs/tools/X11/xpra/default.nix
> @@ -84,6 +86,12 @@ in buildPythonApplication rec {
>      ./fix-122159.patch # https://github.com/NixOS/nixpkgs/issues/122159
>    ];
>  
> +  postPatch = lib.optionalString stdenv.isLinux ''
> +    # Note: xposix is renamed to posix in v5.
> +    substituteInPlace xpra/platform/xposix/features.py \
> +      --replace "/usr/bin/xdg-open" "${xdg-utils}/bin/xdg-open"

Oops, sorry; I didn't realize this was deprecated. Replaced it with `--replace-fail`.
