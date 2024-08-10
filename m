From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mealie: modernize
Date: Sat, 10 Aug 2024 21:36:19 +0000
Message-ID: <333765.rc1712745070@nixpkgs.nixlore.dev>
In-Reply-To: <333765.patch.c7caf3faca15@nixpkgs.nixlore.dev>
References: <333765@nixpkgs.nixlore.dev> <333765.patch.c7caf3faca15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333765#discussion_r1712745070
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
> @@ -41,22 +41,20 @@ let
> [...]
>  
> -  nativeBuildInputs = [
> -    pythonpkgs.poetry-core
> -    makeWrapper
> -  ];
> +  build-system = with pythonpkgs; [ poetry-core ];
> +
> +  nativeBuildInputs = [ makeWrapper ];

This is surprising - both of these attributes' items are concatenated?
