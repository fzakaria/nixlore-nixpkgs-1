From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tokyo-night-gtk: unstable-2023-01-17 -> unstable-2023-05-30
Date: Tue, 07 Nov 2023 23:24:15 +0000
Message-ID: <262049.rc1385723594@nixpkgs.nixlore.dev>
In-Reply-To: <262049.patch.70bae1d428fa@nixpkgs.nixlore.dev>
References: <262049@nixpkgs.nixlore.dev> <262049.patch.70bae1d428fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262049#discussion_r1385723594
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/tokyo-night-gtk/default.nix b/pkgs/data/themes/tokyo-night-gtk/default.nix
> @@ -1,38 +1,29 @@
> [...]
> +    value = lib.mapAttrs' (variantName: variant: {
> +      name = variantName;
> +      value = callPackage ./generic.nix { inherit prefix type variantName variant; };
> +    }) content;
> +  }) (lib.importJSON ./variants.json);
> +in packages // {
> +  # Not using `symlinkJoin` because it's massively inefficient in this case
> +  full = runCommand "${prefix}_full" { preferLocalBuild = true; } ''

```suggestion
  full = runCommand "${prefix}_full" { preferLocalBuild = true; propagatedUserEnvPkgs = [ gtk-engine-murrine gnome-themes-extra ]; } ''
```
