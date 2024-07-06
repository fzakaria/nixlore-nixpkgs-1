From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Sat, 06 Jul 2024 06:30:09 +0000
Message-ID: <307880.rc1667315194@nixpkgs.nixlore.dev>
In-Reply-To: <307880.rc1667253384@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.rc1667253384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1667315194
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ld64/package.nix b/pkgs/by-name/ld/ld64/package.nix
> @@ -0,0 +1,184 @@
> [...]
> +    # ld64 will search `/usr/lib`, `/Library/Frameworks`, etc by default. Disable that.
> +    ./0008-Disable-searching-in-standard-library-locations.patch
> +  ];
> +
> +  postPatch = ''
> +    substitute ${./meson.build} meson.build \
> +      --subst-var-by targetPrefix '${targetPrefix}' \
> +      --subst-var version

i don't have a strong preference, if the version needs to be substituted seems fine to just leave as is.
