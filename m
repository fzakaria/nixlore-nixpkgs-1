From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] texinfoInteractive: fix tests
Date: Sat, 26 Apr 2025 16:14:34 +0000
Message-ID: <402055.rc2061435729@nixpkgs.nixlore.dev>
In-Reply-To: <402055.rc2061417805@nixpkgs.nixlore.dev>
References: <402055@nixpkgs.nixlore.dev> <402055.rc2061417805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402055#discussion_r2061435729
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/texinfo/common.nix b/pkgs/development/tools/misc/texinfo/common.nix
> @@ -113,9 +114,19 @@ stdenv.mkDerivation {
> [...]
>    nativeCheckInputs = [ procps ] ++ optionals stdenv.buildPlatform.isFreeBSD [ freebsd.locale ];
> +  checkInputs = optionals (lib.versionAtLeast version "7.2") [ glibcLocales ];
>  
>    doCheck = interactive && !stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isSunOS; # flaky
>  
> +  # musl does not support locales.
> +  preCheck =
> +    if interactive && stdenv.hostPlatform.isMusl then

Yes, it would cause a mass rebuild. As I noted in the PR body I'll clean this all up on staging.
