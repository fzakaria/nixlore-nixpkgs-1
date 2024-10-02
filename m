From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php8{1..3}Extensions.soap: fix tests
Date: Wed, 02 Oct 2024 10:45:50 +0000
Message-ID: <345893.rc1784291327@nixpkgs.nixlore.dev>
In-Reply-To: <345893.patch.a06b0e266a4c@nixpkgs.nixlore.dev>
References: <345893@nixpkgs.nixlore.dev> <345893.patch.a06b0e266a4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345893#discussion_r1784291327
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -160,7 +160,7 @@ in {
>        checkPhase = ''
>          runHook preCheck
>  
> -        NO_INTERACTION=yes SKIP_PERF_SENSITIVE=yes make test
> +        NO_INTERACTION=yes SKIP_PERF_SENSITIVE=yes make test TESTS="--offline"

See also https://github.com/NixOS/nixpkgs/pull/337665, the proper env var should be  `SKIP_ONLINE_TESTS` IIRC.
