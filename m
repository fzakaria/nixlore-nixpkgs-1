From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add meta.repository (fixed)
Date: Wed, 03 Apr 2024 18:52:26 +0000
Message-ID: <300313.rc1550290877@nixpkgs.nixlore.dev>
In-Reply-To: <300313@nixpkgs.nixlore.dev>
References: <300313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300313#discussion_r1550290877
X-GitHub-Login: ghost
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

fixing these seems out of scope of this PR and not required for meta repository, in my opinion. there are other similar uses in the source tree, eg: `outfox` and there aren't any checks to prevent PRs from adding a src which can not be evaluated on some systems.

i don't see what the downside is of just leaving these cases as is.
