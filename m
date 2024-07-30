From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mealie: 1.9.0 -> 1.11.0 + replace relative paths from source with nix store dir
Date: Tue, 30 Jul 2024 09:02:12 +0000
Message-ID: <331029.rc1696605398@nixpkgs.nixlore.dev>
In-Reply-To: <331029.patch.0ec7dd501176@nixpkgs.nixlore.dev>
References: <331029@nixpkgs.nixlore.dev> <331029.patch.0ec7dd501176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331029#discussion_r1696605398
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
> @@ -92,9 +92,17 @@ pythonpkgs.buildPythonPackage rec {
>      uvicorn
>    ];
>  
> -  postPatch = ''
> +  patchPhase = ''

Keep it as a `postPatch` please, that way someone can still rely on `patches` working when overriding the package.
