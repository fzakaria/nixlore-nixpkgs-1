From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] util-linux: add cryptsetup support
Date: Sun, 02 Mar 2025 07:23:02 +0000
Message-ID: <386257.rc1976558451@nixpkgs.nixlore.dev>
In-Reply-To: <386257.rc1976551529@nixpkgs.nixlore.dev>
References: <386257@nixpkgs.nixlore.dev> <386257.rc1976551529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386257#discussion_r1976558451
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/util-linux/package.nix b/pkgs/by-name/ut/util-linux/package.nix
> @@ -113,17 +128,21 @@ stdenv.mkDerivation rec {
> [...]
> -  ] ++ lib.optionals translateManpages [ po4a ];
> +  nativeBuildInputs =
> +    [
> +      pkg-config
> +      installShellFiles
> +    ]
> +    ++ lib.optionals translateManpages [ po4a ]
> +    ++ lib.optionals (cryptsetupSupport == "dlopen") [ cryptsetup ];

Same as other comment.
