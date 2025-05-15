From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eloquent: init at 1.2
Date: Thu, 15 May 2025 11:04:54 +0000
Message-ID: <406301.rc2090916076@nixpkgs.nixlore.dev>
In-Reply-To: <406301.patch.acc13227f63a@nixpkgs.nixlore.dev>
References: <406301@nixpkgs.nixlore.dev> <406301.patch.acc13227f63a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406301#discussion_r2090916076
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/eloquent/package.nix b/pkgs/by-name/el/eloquent/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +    gsettings-desktop-schemas
> +    gtk4
> +    libadwaita
> +    libportal-gtk4
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace troll/gjspack/bin/gjspack --replace-fail "/usr/bin/env -S gjs" "${gjs}/bin/gjs"

```suggestion
    substituteInPlace troll/gjspack/bin/gjspack \
      --replace-fail "/usr/bin/env -S gjs" "${gjs}/bin/gjs"
```
Nit (same for the others).
