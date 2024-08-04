From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] material-maker: init at 1.3
Date: Sun, 04 Aug 2024 14:18:02 +0000
Message-ID: <331491.rc1703224806@nixpkgs.nixlore.dev>
In-Reply-To: <331491.patch.2ff37bd463d4@nixpkgs.nixlore.dev>
References: <331491@nixpkgs.nixlore.dev> <331491.patch.2ff37bd463d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331491#discussion_r1703224806
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/material-maker/package.nix b/pkgs/by-name/ma/material-maker/package.nix
> @@ -0,0 +1,156 @@
> [...]
> +
> +  desktopItems = makeDesktopItem {
> +    name = "material-maker";
> +    exec = "material-maker";
> +    icon = "material-maker";
> +    genericName = "Procedural texture generation and 3D model painting tool";
> +    desktopName = "Material Maker";
> +    comment = finalAttrs.meta.description;

I think this is my final suggestion as everything else looks good.

Changes to meta shouldn't cause a rebuild. We can opt to the the comment from the upstream [desktop file](https://github.com/RodZill4/material-maker/blob/0268009d02061c566c281a0d65adde67f2f1caa1/material_maker/misc/linux/io.github.RodZill4.Material-Maker.desktop#L5) here as well

```suggestion
    comment = "Generate textures procedurally for use in PBR engines and paint 3D models";
```
