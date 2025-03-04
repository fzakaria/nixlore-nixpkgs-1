From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eliza: init at 0-unstable-2025-02-21
Date: Tue, 04 Mar 2025 02:35:03 +0000
Message-ID: <386830.rc1978512162@nixpkgs.nixlore.dev>
In-Reply-To: <386830.patch.8cb478950261@nixpkgs.nixlore.dev>
References: <386830@nixpkgs.nixlore.dev> <386830.patch.8cb478950261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386830#discussion_r1978512162
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/eliza/package.nix b/pkgs/by-name/el/eliza/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    runHook preCheck
> +    ./eliza --help
> +    runHook postCheck
> +  '';
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    clang++ -std=c++20 -pedantic -o eliza ./src/eliza.cpp

Maybe don't hardcode clang. Will the package build with GCC? If so, please just use $CC so that we don't have to pull Clang/LLVM when we don't have to.
