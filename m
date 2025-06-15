From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.05] valkey: apply patch for CVE-2025-27151
Date: Sun, 15 Jun 2025 09:30:30 +0000
Message-ID: <416794.rc2147505587@nixpkgs.nixlore.dev>
In-Reply-To: <416794.rc2147489604@nixpkgs.nixlore.dev>
References: <416794@nixpkgs.nixlore.dev> <416794.rc2147489604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416794#discussion_r2147505587
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/valkey/package.nix b/pkgs/by-name/va/valkey/package.nix
> @@ -32,7 +33,13 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-IzerctJUc478dJu2AH20s/A3psiAZWDjQG3USQWqpos=";
>    };
>  
> -  patches = lib.optional useSystemJemalloc ./use_system_jemalloc.patch;
> +  patches = [
> +    (fetchpatch2 {

Done but could you please explain why?

The example given in https://github.com/NixOS/nixpkgs/tree/master/pkgs#fetching-patches does not fetch a patch will full references, same for the tests in `pkgs/build-support/fetchpatch/tests.nix`.
