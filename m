From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crust: init at 0.6
Date: Tue, 16 Jan 2024 16:39:56 +0000
Message-ID: <279769.rc1453689484@nixpkgs.nixlore.dev>
In-Reply-To: <279769.patch.5241a5ea4149@nixpkgs.nixlore.dev>
References: <279769@nixpkgs.nixlore.dev> <279769.patch.5241a5ea4149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279769#discussion_r1453689484
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -588,6 +588,9 @@ with pkgs;
>  
>    crow-translate = libsForQt5.callPackage ../applications/misc/crow-translate { };
>  
> +  inherit (callPackage ../misc/crust { })
> +    crustFirmwareOrangePi3LTS;
> +

Nit: if the package is gonna end up in `pkgs/misc` anyway, probably put it under `pkgs/by-name`. See:
- https://github.com/NixOS/rfcs/blob/master/rfcs/0140-simple-package-paths.md
- https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md
