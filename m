From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.mkDerivation: Add `env` argument
Date: Fri, 11 Jul 2025 21:33:09 +0000
Message-ID: <424368.rc2201914563@nixpkgs.nixlore.dev>
In-Reply-To: <424368.rc2201587894@nixpkgs.nixlore.dev>
References: <424368@nixpkgs.nixlore.dev> <424368.rc2201587894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424368#discussion_r2201914563
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -57,6 +57,8 @@ in
>    },
>    sourceRoot ? null,
>    setSourceRoot ? null,
> +  # Extra environment variables to set in the build and shell.

Thanks, I clarified the language here. The variables are set in the build and the `passthru.env` shell, but not a shell created with `haskellPackages.shellFor`. It's just confusing that there's two ways of making shells.
