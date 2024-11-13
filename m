From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprwall: init at 0.1.8
Date: Wed, 13 Nov 2024 13:17:07 +0000
Message-ID: <355386.rc1840254186@nixpkgs.nixlore.dev>
In-Reply-To: <355386.patch.ae53b42a9787@nixpkgs.nixlore.dev>
References: <355386@nixpkgs.nixlore.dev> <355386.patch.ae53b42a9787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355386#discussion_r1840254186
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprwall/package.nix b/pkgs/by-name/hy/hyprwall/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    gtk3
> +  ];
> +
> +  postInstall = ''
> +    install -Dm644 hyprwall.desktop -t $out/share/applications
> +    install -Dm644 hyprwall.png -t $out/share/pixmaps
> +    substituteInPlace "$out/share/applications/hyprwall.desktop" \
> +      --replace-fail 'Exec=/usr/bin/hyprwall' "Exec=hyprwall"  '';

```suggestion
      --replace-fail 'Exec=/usr/bin/hyprwall' "Exec=hyprwall"
    '';
```
