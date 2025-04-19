From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pet: add bash and fish shell completions
Date: Sat, 19 Apr 2025 07:25:14 +0000
Message-ID: <399954.rc2051419720@nixpkgs.nixlore.dev>
In-Reply-To: <399954.patch.6021a59e081e@nixpkgs.nixlore.dev>
References: <399954@nixpkgs.nixlore.dev> <399954.patch.6021a59e081e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399954#discussion_r2051419720
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/pet/package.nix b/pkgs/by-name/pe/pet/package.nix
> @@ -32,9 +33,12 @@ buildGoModule rec {
>      installShellFiles
>    ];
>  
> -  postInstall = ''
> +  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    export HOME=$TMPDIR

Remove this and use writableTmpDirAsHomeHook
