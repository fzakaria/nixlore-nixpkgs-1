From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyprland: init at 1.4.1
Date: Thu, 26 Oct 2023 22:59:14 +0000
Message-ID: <263010.rc1373905503@nixpkgs.nixlore.dev>
In-Reply-To: <263010.patch.6530f35f4e74@nixpkgs.nixlore.dev>
References: <263010@nixpkgs.nixlore.dev> <263010.patch.6530f35f4e74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263010#discussion_r1373905503
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyprland/package.nix b/pkgs/by-name/py/pyprland/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  nativeBuildInputs = with python3Packages; [ poetry-core ];
> +
> +  postInstall = ''
> +    # redunant execute permissions on file, that fails when run
> +    chmod -x $out/${python3Packages.python.sitePackages}/pyprland/command.py
> +  '';
> +

```suggestion

   pythonImportsCheck = [ "pyprland" "pyprland.common" "pyprland.plugins" "pyprland.plugins.interface" "pyprland.plugins.ironbar" ];

```
maybe split over multiple lines
