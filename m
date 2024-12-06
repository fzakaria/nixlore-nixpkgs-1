From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] screenconfig: init at 0.1.0
Date: Fri, 06 Dec 2024 07:53:30 +0000
Message-ID: <334104.rc1872746356@nixpkgs.nixlore.dev>
In-Reply-To: <334104.patch.ed9d23079539@nixpkgs.nixlore.dev>
References: <334104@nixpkgs.nixlore.dev> <334104.patch.ed9d23079539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334104#discussion_r1872746356
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/screenconfig/package.nix b/pkgs/by-name/sc/screenconfig/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  };
> +  build-system = [ python3.pkgs.setuptools ];
> +  propagatedBuildInputs = [
> +    python3.pkgs.toml
> +    xrandr
> +    srandrd
> +    feh
> +  ];

Separate python & other deps
```suggestion
  dependencies = with python3.pkgs; [
    toml
  ];
  
  buildInputs = [
    xrandr
    srandrd
    feh
  ];
```
