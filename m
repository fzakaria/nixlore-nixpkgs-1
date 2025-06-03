From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.chromadb: fixes
Date: Tue, 03 Jun 2025 17:06:43 +0000
Message-ID: <412528.rc2124451157@nixpkgs.nixlore.dev>
In-Reply-To: <412528.rc2123057789@nixpkgs.nixlore.dev>
References: <412528@nixpkgs.nixlore.dev> <412528.rc2123057789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412528#discussion_r2124451157
X-GitHub-Login: sarahec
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

Final change on this: moved the wandb change into #413654
