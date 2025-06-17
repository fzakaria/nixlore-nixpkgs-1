From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wp-cli: 2.10.0 -> 2.12.0
Date: Tue, 17 Jun 2025 13:43:05 +0000
Message-ID: <414708.rc2152316713@nixpkgs.nixlore.dev>
In-Reply-To: <414708.patch.e944bc933be7@nixpkgs.nixlore.dev>
References: <414708@nixpkgs.nixlore.dev> <414708.patch.e944bc933be7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414708#discussion_r2152316713
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wp/wp-cli/package.nix b/pkgs/by-name/wp/wp-cli/package.nix
> @@ -72,9 +75,22 @@ stdenv.mkDerivation (finalAttrs: {
>    doInstallCheck = true;
>  
>    installCheckPhase = ''
> +    runHook preInstallCheck

we should just use `versionCheckHook` instead of doing this manually
