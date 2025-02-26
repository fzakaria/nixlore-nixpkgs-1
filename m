From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renovate: 39.153.1 -> 39.191.0
Date: Wed, 26 Feb 2025 15:12:36 +0000
Message-ID: <385130.rc1971787853@nixpkgs.nixlore.dev>
In-Reply-To: <385130.patch.8f30d7fa7226@nixpkgs.nixlore.dev>
References: <385130@nixpkgs.nixlore.dev> <385130.patch.8f30d7fa7226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385130#discussion_r1971787853
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/renovate/package.nix b/pkgs/by-name/re/renovate/package.nix
> @@ -33,14 +32,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    pnpm_9.configHook
> +    pnpm.configHook
>      python3
>      yq-go
>    ] ++ lib.optional stdenv.hostPlatform.isDarwin xcbuild;
>  
> -  pnpmDeps = pnpm_9.fetchDeps {
> +  pnpmDeps = pnpm.fetchDeps {

please pin pnpm to pnpm_10 if it needs an upgrade, unpinned pnpm hashes otherwise get out of date on major upgrades
