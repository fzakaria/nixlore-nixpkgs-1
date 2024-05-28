From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.cleanlab: 2.6.1 -> 2.6.5
Date: Tue, 28 May 2024 19:56:17 +0000
Message-ID: <315338.rc1617823417@nixpkgs.nixlore.dev>
In-Reply-To: <315338.patch.343878138d62@nixpkgs.nixlore.dev>
References: <315338@nixpkgs.nixlore.dev> <315338.patch.343878138d62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315338#discussion_r1617823417
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cleanlab/default.nix b/pkgs/development/python-modules/cleanlab/default.nix
> @@ -9,36 +9,37 @@
> [...]
> +    hash = "sha256-wehvGh27Ey1YK+eWTjT6jRwa7yqPpx3P0HUNePoljpw=";
>    };
>  
> -  nativeBuildInputs = [ setuptools ];
> +  build-system = [ setuptools ];
>  
> -  propagatedBuildInputs = [
> +  dependencies = [

missing dependency `numpy`: https://github.com/cleanlab/cleanlab/blob/v2.6.5/pyproject.toml#L12
