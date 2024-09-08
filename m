From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amber-lang: 0.3.3-alpha -> 0.3.5-alpha, `passthru.updateScript`
Date: Sun, 08 Sep 2024 14:50:58 +0000
Message-ID: <340439.rc1749258208@nixpkgs.nixlore.dev>
In-Reply-To: <340439.patch.0dc30d7f8f30@nixpkgs.nixlore.dev>
References: <340439@nixpkgs.nixlore.dev> <340439.patch.0dc30d7f8f30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340439#discussion_r1749258208
X-GitHub-Login: Aleksanaa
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

It has been picked up by r-ryantm, but since it doesn't pass tests, r-ryantm didn't open PRs. See https://nixpkgs-update-logs.nix-community.org/amber-lang/
