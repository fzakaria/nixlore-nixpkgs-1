From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano: unbreak on darwin
Date: Tue, 17 Jun 2025 11:55:27 +0000
Message-ID: <417500.rc2152076804@nixpkgs.nixlore.dev>
In-Reply-To: <417500.rc2151963309@nixpkgs.nixlore.dev>
References: <417500@nixpkgs.nixlore.dev> <417500.rc2151963309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417500#discussion_r2152076804
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nano/package.nix b/pkgs/by-name/na/nano/package.nix
> @@ -64,6 +64,10 @@ stdenv.mkDerivation rec {
>          cp ${nixSyntaxHighlight}/nix.nanorc $out/share/nano/
>        '';
>  
> +  # https://hydra.nixos.org/build/300187289/nixlog/1
> +  # openat-die.c:57:10: error: format string is not a string literal (potentially insecure) [-Werror,-Wformat-security]
> +  hardeningDisable = lib.optionals stdenv.hostPlatform.isDarwin [ "format" ];

> This should be `isDarwin` as the failures happen specifically on those platforms.

It's not enough. We have some packages that need to be built with clang, and some attempts are using clang as the default compiler. I hope we can always try to find the root cause instead of just turning off the error check when it appears.
