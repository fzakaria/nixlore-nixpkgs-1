From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckstation: 0.1-6292 -> 0.1-6658
Date: Fri, 24 May 2024 06:40:02 +0000
Message-ID: <309064.rc1612924282@nixpkgs.nixlore.dev>
In-Reply-To: <309064.patch.9b1c6681273b@nixpkgs.nixlore.dev>
References: <309064@nixpkgs.nixlore.dev> <309064.patch.9b1c6681273b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309064#discussion_r1612924282
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/duckstation/package.nix b/pkgs/by-name/du/duckstation/package.nix
> @@ -71,21 +71,22 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      (lib.cmakeBool "BUILD_TESTS" true)
>    ];
>  
> -  doInstallCheck = true;
> -
> -  installCheckPhase = ''
> -    runHook preCheck
> +  qtWrapperArgs =

There is no concensus even in https://github.com/jtojnar/nixpkgs-hammering/blob/main/explanations/attribute-ordering.md about where to put this argument. I think this commit should be dropped.
