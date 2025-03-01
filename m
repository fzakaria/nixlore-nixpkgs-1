From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.dukpy: mark as broken on clang
Date: Sat, 01 Mar 2025 23:05:52 +0000
Message-ID: <386247.rc1976505568@nixpkgs.nixlore.dev>
In-Reply-To: <386247.patch.f82b910f0248@nixpkgs.nixlore.dev>
References: <386247@nixpkgs.nixlore.dev> <386247.patch.f82b910f0248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386247#discussion_r1976505568
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dukpy/default.nix b/pkgs/development/python-modules/dukpy/default.nix
> @@ -55,5 +55,10 @@ buildPythonPackage rec {
>      license = lib.licenses.mit;
>      maintainers = with lib.maintainers; [ ruby0b ];
>      mainProgram = "dukpy";
> +    badPlatforms = [
> +      # error: 'TARGET_OS_BRIDGE' is not defined, evaluates to 0 [-Werror,-Wundef-prefix=TARGET_OS_]
> +      # https://github.com/amol-/dukpy/issues/82
> +      lib.systems.inspect.patterns.isDarwin

This should be something like `isClang`?
