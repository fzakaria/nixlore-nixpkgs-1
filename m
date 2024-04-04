From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anyrun: init at 0-unstable-2023-12-01
Date: Thu, 04 Apr 2024 12:40:25 +0000
Message-ID: <270197.rc1551603998@nixpkgs.nixlore.dev>
In-Reply-To: <270197.rc1551457836@nixpkgs.nixlore.dev>
References: <270197@nixpkgs.nixlore.dev> <270197.rc1551457836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270197#discussion_r1551603998
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anyrun/package.nix b/pkgs/by-name/an/anyrun/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +    darwin.apple_sdk.frameworks.Security
> +  ] ++ lib.optionals stdenv.isLinux [
> +    wayland
> +  ];
> +
> +  preFixup = ''
> +    gappsWrapperArgs+=(
> +     --prefix ANYRUN_PLUGINS : $out/lib

not needed
