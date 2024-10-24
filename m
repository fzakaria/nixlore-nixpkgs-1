From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] open{jdk{8,11,17,21,23},jfx{17,21,23}}: deduplicate
Date: Thu, 24 Oct 2024 04:24:39 +0000
Message-ID: <350736.rc1814225461@nixpkgs.nixlore.dev>
In-Reply-To: <350736.patch.bb161ee13880@nixpkgs.nixlore.dev>
References: <350736@nixpkgs.nixlore.dev> <350736.patch.bb161ee13880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350736#discussion_r1814225461
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
> @@ -0,0 +1,664 @@
> [...]
> +      # Setup fallback fonts
> +      ${lib.optionalString (!headless) ''
> +        mkdir -p $jre/lib/openjdk/jre/lib/fonts
> +        ln -s ${liberation_ttf}/share/fonts/truetype $jre/lib/openjdk/jre/lib/fonts/fallback
> +      ''}
> +
> +      # Remove duplicate binaries.
> +      for i in $(cd $out/lib/openjdk/bin && echo *); do

Wouldn't `ls $out/lib/openjdk/bin` work?
