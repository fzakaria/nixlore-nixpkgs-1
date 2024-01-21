From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xsimd: disable on PowerPC (no Altivec, build fails)
Date: Sun, 21 Jan 2024 06:58:28 +0000
Message-ID: <279475.rc1460735643@nixpkgs.nixlore.dev>
In-Reply-To: <279475.patch.b48f51e537ed@nixpkgs.nixlore.dev>
References: <279475@nixpkgs.nixlore.dev> <279475.patch.b48f51e537ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279475#discussion_r1460735643
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xsimd/default.nix b/pkgs/development/libraries/xsimd/default.nix
> @@ -56,5 +56,6 @@ stdenv.mkDerivation (finalAttrs: {
>      license = licenses.bsd3;
>      maintainers = with maintainers; [ tobim ];
>      platforms = platforms.all;
> +    badPlatforms = [ lib.systems.inspect.patterns.isPower ];  # no AltiVec support, build fails

It shouldn't necessarily block this PR, but is upstream aware of this issue? Could we put a link here perhaps?
