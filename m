From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] open{jdk{8,11,17,21,23},jfx{17,21,23}}: deduplicate
Date: Thu, 24 Oct 2024 13:32:05 +0000
Message-ID: <350736.rc1815001976@nixpkgs.nixlore.dev>
In-Reply-To: <350736.rc1814195090@nixpkgs.nixlore.dev>
References: <350736@nixpkgs.nixlore.dev> <350736.rc1814195090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350736#discussion_r1815001976
X-GitHub-Login: thiagokokada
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

I think this is the difference of using a list instead of a set (not that Nix has a native set data type), and like @emilazy said this actually can cause a build to differ (e.g.: this will change the order of applications appears in `$PATH` for `nativeBuildInputs`), so I don't think this is unresonable behavior.
