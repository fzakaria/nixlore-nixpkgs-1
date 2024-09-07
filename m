From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/espanso: add required capabilities for wayland
Date: Sat, 07 Sep 2024 09:30:01 +0000
Message-ID: <339594.rc1748024189@nixpkgs.nixlore.dev>
In-Reply-To: <339594.patch.f478ca0d8249@nixpkgs.nixlore.dev>
References: <339594@nixpkgs.nixlore.dev> <339594.patch.f478ca0d8249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339594#discussion_r1748024189
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/espanso.nix b/nixos/modules/services/desktops/espanso.nix
> @@ -15,16 +15,36 @@ in {
> [...]
> -        ExecStart = "${lib.getExe cfg.package} daemon";
> -        Restart = "on-failure";
> -      };
> -      wantedBy = [ "default.target" ];
> -    };
> +  config =
> +    let
> +      wayland = cfg.package == pkgs.espanso-wayland;

It might be better to do something like
```suggestion
      wayland = builtins.elem "wayland" cfg.package.buildFeatures;
```
Otherwise this will probably not work if one pulls an `espanso-wayland` package from another nixpkgs branch (e.g., if one runs nixos-2405 but pulls espanso-wayland from nixpkgs-unstable).
