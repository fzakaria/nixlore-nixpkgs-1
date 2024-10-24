From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] open{jdk{8,11,17,21,23},jfx{17,21,23}}: deduplicate
Date: Thu, 24 Oct 2024 13:27:49 +0000
Message-ID: <350736.rc1814994183@nixpkgs.nixlore.dev>
In-Reply-To: <350736.rc1814195090@nixpkgs.nixlore.dev>
References: <350736@nixpkgs.nixlore.dev> <350736.rc1814195090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350736#discussion_r1814994183
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
> @@ -0,0 +1,664 @@
> [...]
> +      autoconf
> +    ]
> +    ++ lib.optionals (!atLeast11) [
> +      lndir
> +    ]
> +    ++ [
> +      unzip
> +    ]

I have less faith in Nix today than I did yesterday. Input packages are seriously not sorted and deduplicated?? Gah. This can be marked resolved.
