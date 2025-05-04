From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pre-commit: add gitMinimal to wrapper
Date: Sun, 04 May 2025 16:53:41 +0000
Message-ID: <404133.rc2072661806@nixpkgs.nixlore.dev>
In-Reply-To: <404133.patch.58f90dea1e9c@nixpkgs.nixlore.dev>
References: <404133@nixpkgs.nixlore.dev> <404133.patch.58f90dea1e9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404133#discussion_r2072661806
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/pre-commit/package.nix b/pkgs/by-name/pr/pre-commit/package.nix
> @@ -197,6 +197,10 @@ buildPythonApplication rec {
>      "pre_commit"
>    ];
>  
> +  preFixup = ''
> +    makeWrapperArgs+=(--suffix PATH : ${lib.makeBinPath [ gitMinimal ]})

Add a comment here saying this intentionally adds a fallback/low-prio git? (Or else someone might change it to --prefix or --set for purity.)
