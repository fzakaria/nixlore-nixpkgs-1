From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] material-maker: init at 1.3
Date: Thu, 01 Aug 2024 14:25:45 +0000
Message-ID: <331491.rc1700298877@nixpkgs.nixlore.dev>
In-Reply-To: <331491.patch.2ff37bd463d4@nixpkgs.nixlore.dev>
References: <331491@nixpkgs.nixlore.dev> <331491.patch.2ff37bd463d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331491#discussion_r1700298877
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/material-maker/package.nix b/pkgs/by-name/ma/material-maker/package.nix
> @@ -0,0 +1,144 @@
> [...]
> +      comment = meta.description;
> +      categories = [
> +        "Graphics"
> +        "Development"
> +      ];
> +      keywords = [ "material" ];
> +    })
> +  ];

We can use some information from the upstream [desktop file](https://github.com/RodZill4/material-maker/blob/0268009d02061c566c281a0d65adde67f2f1caa1/material_maker/misc/linux/io.github.RodZill4.Material-Maker.desktop).

Also, we don't have to call `makeDesktopItem` from a list as we only have one desktop file.

```suggestion
  desktopItems = makeDesktopItem {
    name = "material-maker";
    exec = "material-maker";
    icon = "material-maker";
    genericName = "Procedural texture generation and 3D model painting tool";
    desktopName = "Material Maker";
    comment = meta.description;
    terminal = false;
    categories = [
      "Graphics"
      "3DGraphics"
    ];
    keywords = [ "material" ];
  };
```
