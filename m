From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] refine: init at 0.4.0
Date: Tue, 07 Jan 2025 10:49:51 +0000
Message-ID: <370574.rc1905270319@nixpkgs.nixlore.dev>
In-Reply-To: <370574.patch.e93a0ea58aaf@nixpkgs.nixlore.dev>
References: <370574@nixpkgs.nixlore.dev> <370574.patch.e93a0ea58aaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370574#discussion_r1905270319
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/refine/package.nix b/pkgs/by-name/re/refine/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +  python3Packages,
> +  libportal,
> +  libportal-gtk4,
> +  appstream,
> +  gtk4,
> +  glib,
> +}:
> +

```suggestion

let
  libadwaita' = libadwaita.overrideAttrs (finalAttrs: oldAttrs: {
    version = "1.6.2-unstable-2025-01-02";

    src = oldAttrs.src.override {
      rev = "f5f0e7ce69405846a8f8bdad11cef2e2a7e99010";
      hash = "sha256-n5RbGHtt2g627T/Tg8m3PjYIl9wfYTIcrplq1pdKAXk=";
    };
  });
in
```

Looks like upstream is [using](https://gitlab.gnome.org/TheEvilSkeleton/Refine/-/blob/371932becfea4255a4fee95908d5ecf072faf15e/refine/main.py#L94-100) an [unstable](https://gnome.pages.gitlab.gnome.org/libadwaita/doc/main/method.AboutDialog.add_other_app.html) libadwaita API. We'll need to make sure it has it
