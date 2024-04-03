From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add meta.repository (fixed)
Date: Wed, 03 Apr 2024 19:05:49 +0000
Message-ID: <300313.rc1550306158@nixpkgs.nixlore.dev>
In-Reply-To: <300313.rc1550290877@nixpkgs.nixlore.dev>
References: <300313@nixpkgs.nixlore.dev> <300313.rc1550290877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300313#discussion_r1550306158
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/sane/backends/brscan4/default.nix b/pkgs/applications/graphics/sane/backends/brscan4/default.nix
> @@ -21,7 +21,8 @@ stdenv.mkDerivation rec {
>        url = "https://download.brother.com/welcome/dlf006645/${pname}-${version}.amd64.deb";
>        sha256 = "sha256-Gpr5456MCNpyam3g2qPo7S3aEZFMaUGR8bu7YmRY8xk=";
>      };
> -  }."${stdenv.hostPlatform.system}";
> +  # specify a default so src can be evaluated on any platform
> +  }."${stdenv.hostPlatform.system}" or { };

outfox uses `throw`, which can be caught using tryEval.  a throw error doesn't cause ofborg-eval to fail, since there is a tryEval in `release-attrpaths-superset.nix`.

the main user of this field will be nixos-search, which requires `meta` to be fully evaluated and converted into json, although i suppose it's probably fine as long as that is possible on x86_64-linux.
