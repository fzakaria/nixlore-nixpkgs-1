From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddosify: 1.0.6 -> 2.6.0
Date: Mon, 28 Apr 2025 05:29:45 +0000
Message-ID: <400560.rc2062911643@nixpkgs.nixlore.dev>
In-Reply-To: <400560.patch.cd74b6e7666c@nixpkgs.nixlore.dev>
References: <400560@nixpkgs.nixlore.dev> <400560.patch.cd74b6e7666c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400560#discussion_r2062911643
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dd/ddosify/package.nix b/pkgs/by-name/dd/ddosify/package.nix
> @@ -31,15 +33,19 @@ buildGoModule rec {
> [...]
>  
>    installCheckPhase = ''
> -    $out/bin/ddosify -version | grep ${version} > /dev/null
> +    runHook preInstallCheck
> +
> +    $out/bin/ddosify -version | grep ${finalAttrs.version} > /dev/null
> +
> +    runHook postInstallCheck

How about using `versionCheckHook` ?
