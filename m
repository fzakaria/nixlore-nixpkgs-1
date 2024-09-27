From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amber-lang: 0.3.3-alpha -> 0.3.5-alpha, `passthru.updateScript`
Date: Fri, 27 Sep 2024 14:08:27 +0000
Message-ID: <340439.rc1778690691@nixpkgs.nixlore.dev>
In-Reply-To: <340439.rc1749258208@nixpkgs.nixlore.dev>
References: <340439@nixpkgs.nixlore.dev> <340439.rc1749258208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340439#discussion_r1778690691
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amber-lang/package.nix b/pkgs/by-name/am/amber-lang/package.nix
> @@ -36,14 +37,22 @@ rustPlatform.buildRustPackage rec {
> [...]
>    '';
> 
> -  passthru.tests.run = runCommand "amber-lang-eval-test" { nativeBuildInputs = [ amber-lang ]; } ''
> -    diff -U3 --color=auto <(amber -e 'echo "Hello, World"') <(echo 'Hello, World')
> -    touch $out
> -  '';
> +  passthru = {
> +    updateScript = nix-update-script { };

If we know that updating via nix-update works well, preferring it is absolutely fine.
