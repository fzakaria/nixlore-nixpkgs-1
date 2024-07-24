From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-gtk-theme: init at 0-unstable-2024-07-22
Date: Wed, 24 Jul 2024 15:06:50 +0000
Message-ID: <327431.rc1689988850@nixpkgs.nixlore.dev>
In-Reply-To: <327431.rc1689034498@nixpkgs.nixlore.dev>
References: <327431@nixpkgs.nixlore.dev> <327431.rc1689034498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327431#discussion_r1689988850
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-gtk-theme/package.nix b/pkgs/by-name/ma/matrix-gtk-theme/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +      cd ../icons
> +      ${lib.optionalString (iconVariants != [ ]) ''
> +        mkdir -p $out/share/icons
> +        cp -a ${toString (map (v: "Matrix-${v}") iconVariants)} $out/share/icons/
> +      ''}
> +      runHook postInstall
> +    '';
> +

This is a update script that automatically fetches the latest commit and updates the hash for hassle free update procedure.

```bash
nix-shell maintainers/scripts/update.nix --argstr package matrix-gtk-theme --argstr commit true
```
using it like this should automatically commit the new revision.
