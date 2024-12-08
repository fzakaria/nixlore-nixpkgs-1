From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clapgrep: init at 1.3.1
Date: Sun, 08 Dec 2024 02:00:40 +0000
Message-ID: <360741.rc1874596457@nixpkgs.nixlore.dev>
In-Reply-To: <360741.patch.bc69e2067c90@nixpkgs.nixlore.dev>
References: <360741@nixpkgs.nixlore.dev> <360741.patch.bc69e2067c90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360741#discussion_r1874596457
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clapgrep/package.nix b/pkgs/by-name/cl/clapgrep/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +
> +  buildInputs = [
> +    gtk4
> +    libadwaita
> +    glib
> +  ];
> +
> +  cargoFlags = [ "--package=clapgrep-gnome" ];

```suggestion
  cargoBuildFlags = [ "--package=clapgrep-gnome" ];
  cargoTestFlags = cargoBuildFlags;
```
I don't believe this is a recognized variable. Correct me if I'm wrong, though
