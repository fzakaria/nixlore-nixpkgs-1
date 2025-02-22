From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winbox4: add MacOS aarch64 support
Date: Sat, 22 Feb 2025 19:33:07 +0000
Message-ID: <384296.rc1966587173@nixpkgs.nixlore.dev>
In-Reply-To: <384296.patch.39a54582d3bf@nixpkgs.nixlore.dev>
References: <384296@nixpkgs.nixlore.dev> <384296.patch.39a54582d3bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384296#discussion_r1966587173
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/winbox4/package.nix b/pkgs/by-name/wi/winbox4/package.nix
> @@ -20,21 +21,35 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> -    autoPatchelfHook
> -    copyDesktopItems
> -    # makeBinaryWrapper does not support --run
> -    makeWrapper
> -    unzip
> -  ];
> +  nativeBuildInputs =
> +    if stdenvNoCC.isDarwin then

Instead of using the classical binary statement `if...then...else`, can you instead use the `lib.optionals <condition> [ <stuff> ]` statement?
