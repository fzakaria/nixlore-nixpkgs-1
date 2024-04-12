From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add the conda package manager
Date: Fri, 12 Apr 2024 13:05:55 +0000
Message-ID: <296461.rc1562524866@nixpkgs.nixlore.dev>
In-Reply-To: <296461.rc1562282511@nixpkgs.nixlore.dev>
References: <296461@nixpkgs.nixlore.dev> <296461.rc1562282511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296461#discussion_r1562524866
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libmamba/package.nix b/pkgs/by-name/li/libmamba/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    owner = "mamba-org";
> +    repo = "mamba";
> +    rev = "${pname}-${version}";
> +    hash = "sha256-HfmvLi9IBWlaGAn2Ej4Bnm4b3l19jEXwNl5IUkdVxi0=";
> +  };
> +  nativeBuildInputs = [
> +    cmake
> +    python3Packages.python

I specifically asked the author to use `python3Packages.python`.

The motivation is that we'd be forced to use `python3Packages` instead of `python3` if we later had to add some python packages as dependencies in order to keep splicing working and avoid bringing diverging versions of the interpreter into the closure. So, might as well always ask for `python3Packages` for consistency
