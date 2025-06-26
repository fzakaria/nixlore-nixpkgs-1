From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lcov: set correct version
Date: Thu, 26 Jun 2025 06:27:23 +0000
Message-ID: <419049.rc2168249755@nixpkgs.nixlore.dev>
In-Reply-To: <419049.patch.b8c668b49c8a@nixpkgs.nixlore.dev>
References: <419049@nixpkgs.nixlore.dev> <419049.patch.b8c668b49c8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419049#discussion_r2168249755
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lc/lcov/package.nix b/pkgs/by-name/lc/lcov/package.nix
> @@ -44,12 +44,11 @@ stdenv.mkDerivation rec {
> [...]
> -    patchShebangs --host bin/{gen*,lcov,perl2lcov}
> -    makeFlagsArray=(PREFIX=$out LCOV_PERL_PATH=${lib.getExe perl})
> +    makeFlagsArray=(PREFIX=$out)
>    '';
>  
>    postInstall = ''
> -    for f in "$out"/bin/{gen*,lcov,perl2lcov}; do
> +    for f in "$out"/bin/{gen*,lcov,llvm2lcov,perl2lcov}; do

I think of "cleanup" as mostly non-functional, but adding llvm2lcov here seems like a packaging fix? Can you explain what's happening?

Nit: The commit message body should consist of full sentences; start with capital letter, end with period.
