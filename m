From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda.withPackages: allow installing Agda without GHC using `ghc = null;`
Date: Wed, 28 May 2025 14:40:15 +0000
Message-ID: <411666.rc2112089638@nixpkgs.nixlore.dev>
In-Reply-To: <411666.patch.17501d776b9a@nixpkgs.nixlore.dev>
References: <411666@nixpkgs.nixlore.dev> <411666.patch.17501d776b9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411666#discussion_r2112089638
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/agda/default.nix b/pkgs/build-support/agda/default.nix
> @@ -66,7 +66,7 @@ let
>        ''
>          mkdir -p $out/bin
>          makeWrapper ${Agda.bin}/bin/agda $out/bin/agda \
> -          --add-flags "--with-compiler=${ghc}/bin/ghc" \
> +          ${if ghc != null then ''--add-flags "--with-compiler=${ghc}/bin/ghc"'' else ""} \

This is lib.optionalString
