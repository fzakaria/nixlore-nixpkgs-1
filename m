From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winbox4: add MacOS aarch64 support
Date: Mon, 24 Feb 2025 09:56:45 +0000
Message-ID: <384296.rc1967318655@nixpkgs.nixlore.dev>
In-Reply-To: <384296.patch.39a54582d3bf@nixpkgs.nixlore.dev>
References: <384296@nixpkgs.nixlore.dev> <384296.patch.39a54582d3bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384296#discussion_r1967318655
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/winbox4/package.nix b/pkgs/by-name/wi/winbox4/package.nix
> @@ -49,16 +64,28 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      zlib
>    ];
>  
> -  installPhase = ''
> -    runHook preInstall
> +  installPhase =
> +    if stdenvNoCC.isDarwin then

Similar to @drupol's comment above, I think this should use `lib.optionalString`
