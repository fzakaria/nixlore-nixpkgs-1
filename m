From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprwall: init at 0.1.8
Date: Wed, 13 Nov 2024 02:20:33 +0000
Message-ID: <355386.rc1839277319@nixpkgs.nixlore.dev>
In-Reply-To: <355386.patch.ae53b42a9787@nixpkgs.nixlore.dev>
References: <355386@nixpkgs.nixlore.dev> <355386.patch.ae53b42a9787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355386#discussion_r1839277319
X-GitHub-Login: Aleksanaa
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

```suggestion
    substituteInPlace "$out/share/applications/hyprwall.desktop" \
      --replace-fail 'Exec=/usr/bin/hyprwall' "Exec=hyprwall"
```

https://github.com/NixOS/nixpkgs/issues/308324
