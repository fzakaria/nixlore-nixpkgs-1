From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cplay-ng: 5.3.1 -> 5.4.0
Date: Mon, 21 Apr 2025 16:18:27 +0000
Message-ID: <400334.rc2052671618@nixpkgs.nixlore.dev>
In-Reply-To: <400334.patch.4c32e3b0c071@nixpkgs.nixlore.dev>
References: <400334@nixpkgs.nixlore.dev> <400334.patch.4c32e3b0c071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400334#discussion_r2052671618
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cp/cplay-ng/package.nix b/pkgs/by-name/cp/cplay-ng/package.nix
> @@ -1,32 +1,27 @@
> [...]
> -
> -  build-system = [
> -    python3.pkgs.setuptools
> -  ];
> +  nativeBuildInputs = [ makeWrapper ];
>  
> -  pyproject = true;
> +  build-system = [ python3Packages.setuptools ];

As far as I can see `pyproject` should remain `true`

https://nixos.org/manual/nixpkgs/unstable/#buildpythonpackage-parameters
> As all other formats are deprecated, you are recommended to set [pyproject] to true.
