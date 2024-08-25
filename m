From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Init Mobsql, Mobroute and Transito, and update Mepo
Date: Sun, 25 Aug 2024 14:17:21 +0000
Message-ID: <335613.rc1730367924@nixpkgs.nixlore.dev>
In-Reply-To: <335613.rc1730288325@nixpkgs.nixlore.dev>
References: <335613@nixpkgs.nixlore.dev> <335613.rc1730288325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335613#discussion_r1730367924
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mobroute/package.nix b/pkgs/by-name/mo/mobroute/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    runHook postBuild
> +  '';
> +
> +  checkPhase = ''
> +    runHook preCheck
> +    HOME=$TMPDIR go test -failfast -p 1 -v -tags=sqlite_math_functions -buildvcs=false ./...
> +    runHook postCheck
> +  '';

Thanks, applied.
