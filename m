From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.chromadb: fixes
Date: Tue, 03 Jun 2025 16:24:53 +0000
Message-ID: <412528.rc2124371740@nixpkgs.nixlore.dev>
In-Reply-To: <412528.rc2123057789@nixpkgs.nixlore.dev>
References: <412528@nixpkgs.nixlore.dev> <412528.rc2123057789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412528#discussion_r2124371740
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

So, here's a fun question: why would a test fail when sandboxed under `writableTmpDirAsHomeHook` but not when you also set `HOME` to a temp dir? This is happening for `test_makedirs_raises_oserror__uses_temp_dir` during `nixpkgs-review`.

I disabled the failing test just now.
