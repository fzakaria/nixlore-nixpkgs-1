From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprwall: init at 0.1.8
Date: Wed, 13 Nov 2024 06:24:42 +0000
Message-ID: <355386.rc1839531818@nixpkgs.nixlore.dev>
In-Reply-To: <355386.rc1839277319@nixpkgs.nixlore.dev>
References: <355386@nixpkgs.nixlore.dev> <355386.rc1839277319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355386#discussion_r1839531818
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprwall/package.nix b/pkgs/by-name/hy/hyprwall/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  ];
> +
> +  postInstall = ''
> +    mkdir -p "$out/share/applications"
> +    mkdir -p "$out/share/icons"
> +    cp hyprwall.desktop "$out/share/applications"
> +    cp hyprwall.png "$out/share/icons"
> +    substituteInPlace "$out/share/applications/hyprwall.desktop" --replace 'Exec=/usr/bin/hyprwall' "Exec=$out/bin/hyprwall"

Aside from this code issue,do you have any links to documentation on how to use substituteInPlace, I wanted to build a python package derivation but the imports check fails.
