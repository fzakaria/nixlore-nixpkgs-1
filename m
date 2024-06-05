From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lxc: added option for unprivileged containers
Date: Wed, 05 Jun 2024 18:28:52 +0000
Message-ID: <310088.rc1628247978@nixpkgs.nixlore.dev>
In-Reply-To: <310088.patch.389de87aed7f@nixpkgs.nixlore.dev>
References: <310088@nixpkgs.nixlore.dev> <310088.patch.389de87aed7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310088#discussion_r1628247978
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lx/lxc/package.nix b/pkgs/by-name/lx/lxc/package.nix
> @@ -51,16 +51,37 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    ];
>  
> +  # /run/current-system/sw/share
> +  postInstall = ''
> +    substituteInPlace $out/etc/default/lxc --replace "$out/etc/default" "/etc/default"
> +    substituteInPlace $out/libexec/lxc/lxc-net --replace "$out/etc/default" "/etc/default"
> +
> +    substituteInPlace $out/share/lxc/templates/lxc-download --replace "$out/share" "/run/current-system/sw/share"

Why are these being changed to current-system? It's generally better to use the full nix store path if possible, which `$out` provides. Otherwise side effects may be introduced.
