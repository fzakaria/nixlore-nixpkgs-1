From: "KSJ2000" <KSJ2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openomf: init at 0.8.1
Date: Sun, 16 Feb 2025 10:44:51 +0000
Message-ID: <382398.rc1957295753@nixpkgs.nixlore.dev>
In-Reply-To: <382398.patch.fafba57b31e9@nixpkgs.nixlore.dev>
References: <382398@nixpkgs.nixlore.dev> <382398.patch.fafba57b31e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382398#discussion_r1957295753
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openomf/package.nix b/pkgs/by-name/op/openomf/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +  ];
> +
> +  postInstall = ''
> +    mkdir -p $out/share/icons/hicolor/256x256/apps
> +    unzip -j ${assets} -d $out/share/games/openomf
> +    unzip -p ${icons} omf-logo/omf-256x256.png > $out/share/icons/hicolor/256x256/apps/org.openomf.OpenOMF.png
> +    install -Dm644 $src/resources/flatpak/org.openomf.OpenOMF.desktop $out/share/applications/org.openomf.OpenOMF.desktop
> +  '';

```suggestion
    ln -s $out/share/games/openomf/* $out/bin
  '';
```
fixes the run problem on aarch64 darwin
