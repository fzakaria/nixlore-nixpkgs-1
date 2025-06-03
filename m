From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.chromadb: fixes
Date: Tue, 03 Jun 2025 08:02:17 +0000
Message-ID: <412528.rc2123057789@nixpkgs.nixlore.dev>
In-Reply-To: <412528@nixpkgs.nixlore.dev>
References: <412528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412528#discussion_r2123057789
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
> @@ -274,6 +274,10 @@ buildPythonPackage rec {
>      writableTmpDirAsHomeHook
>    ];
>  
> +  preCheck = ''
> +    export HOME=$(mktemp -d)
> +  '';
> +

This should already be handled by `writableTmpDirAsHomeHook` (a few lines above).
