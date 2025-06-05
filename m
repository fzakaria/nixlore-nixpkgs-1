From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yodl: 4.03.03 -> 4.05.00
Date: Thu, 05 Jun 2025 14:32:38 +0000
Message-ID: <414128.rc2129008580@nixpkgs.nixlore.dev>
In-Reply-To: <414128.rc2128024797@nixpkgs.nixlore.dev>
References: <414128@nixpkgs.nixlore.dev> <414128.rc2128024797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414128#discussion_r2129008580
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/yodl/package.nix b/pkgs/by-name/yo/yodl/package.nix
> @@ -5,55 +5,77 @@
> [...]
>    buildPhase = ''
> +    runHook preBuild
> +
> +    CXXFLAGS+=' --std=c++20'
> +    export CXXFLAGS
>      ./build programs
>      ./build macros
> -    ./build man

We should fix them rather than not install man pages.
