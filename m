From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] foxglove-studio: init at 2.18.1
Date: Tue, 17 Dec 2024 22:19:03 +0000
Message-ID: <366007.rc1889301801@nixpkgs.nixlore.dev>
In-Reply-To: <366007.rc1889280893@nixpkgs.nixlore.dev>
References: <366007@nixpkgs.nixlore.dev> <366007.rc1889280893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366007#discussion_r1889301801
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foxglove-studio/package.nix b/pkgs/by-name/fo/foxglove-studio/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +      xorg.libXrandr
> +      xorg.libxcb
> +    ];
> +  in ''
> +    patchelf \
> +      --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
> +      --set-rpath "${libPath}:$out/opt/Foxglove Studio/" \
> +      "$out/opt/Foxglove Studio/foxglove-studio"

Hmm. Maybe that's fine then (I'm sure that someone more familiar with patchelf-ing would suggest something better)
