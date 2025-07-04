From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nominatim-ui: rewrite packaging to add missing files and add custom config support
Date: Fri, 04 Jul 2025 14:53:23 +0000
Message-ID: <421464.rc2185570627@nixpkgs.nixlore.dev>
In-Reply-To: <421464.patch.a5c0272928b6@nixpkgs.nixlore.dev>
References: <421464@nixpkgs.nixlore.dev> <421464.patch.a5c0272928b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421464#discussion_r2185570627
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nominatim-ui/package.nix b/pkgs/by-name/no/nominatim-ui/package.nix
> @@ -15,6 +37,43 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    nodejs
> +    yarn
> +  ];
> +
> +  configurePhase = ''
> +    runHook preConfigure
> +
> +    export HOME=$(mktemp -d)

Looks like `writableTmpDirAsHomeHook` in `nativeBuildInputs` should do the trick. (I'm not sure why so many packages use what is presumably a non-reproducible pattern during builds.)
