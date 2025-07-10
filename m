From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] scribus: 1.6.4 -> 1.7.0 & refactor
Date: Thu, 10 Jul 2025 01:03:54 +0000
Message-ID: <420682.rc2196280764@nixpkgs.nixlore.dev>
In-Reply-To: <420682.rc2196274543@nixpkgs.nixlore.dev>
References: <420682@nixpkgs.nixlore.dev> <420682.rc2196274543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420682#discussion_r2196280764
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/scribus/default.nix b/pkgs/applications/office/scribus/default.nix
> @@ -51,37 +64,63 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    qt5.qttools
> +    qt6.qt5compat
> +    qt6.qtbase
> +    qt6.qtdeclarative
> +    qt6.qtimageformats
> +    qt6.qtsvg
> +    qt6.qttools
> +  ] ++ (lib.optionals (!stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isAarch64) [ libmspub ]);

Done. Thanks for the review, didn't know about this pattern!
