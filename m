From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] meshlab{,-unstable}: add darwin support
Date: Thu, 07 Aug 2025 09:46:33 +0000
Message-ID: <396295.rc2259741151@nixpkgs.nixlore.dev>
In-Reply-To: <396295.patch.471f3e398b77@nixpkgs.nixlore.dev>
References: <396295@nixpkgs.nixlore.dev> <396295.patch.471f3e398b77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396295#discussion_r2259741151
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meshlab-unstable/package.nix b/pkgs/by-name/me/meshlab-unstable/package.nix
> @@ -50,11 +52,19 @@ stdenv.mkDerivation {
> [...]
>      rev = "72142583980b6dbfc5b85c6cca226a72f48497a9";
> -    sha256 = "1q7qga4d82pvpcbsp9pi2i7nzdbflhp6q0d3y31kpch9r3r9pzks";
> +    hash = "sha256-ev6b8sgJsjvD8KMBbC6kbrVvTxTxpqsXu/sK1Ih6+OA=";
>      # needed for an updated version of vcg in their submodule
>      fetchSubmodules = true;
>    };
>  
> +  patchPhase = lib.optionalString stdenv.hostPlatform.isDarwin ''

Always use postPatch to not break patches
