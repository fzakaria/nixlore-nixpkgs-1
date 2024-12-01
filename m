From: "FabianRig" <FabianRig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labelle: 1.2.3 --> 1.3.2
Date: Sun, 01 Dec 2024 20:42:54 +0000
Message-ID: <358571.rc1865009664@nixpkgs.nixlore.dev>
In-Reply-To: <358571.rc1863987896@nixpkgs.nixlore.dev>
References: <358571@nixpkgs.nixlore.dev> <358571.rc1863987896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358571#discussion_r1865009664
X-GitHub-Login: FabianRig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/labelle/package.nix b/pkgs/by-name/la/labelle/package.nix
> @@ -8,25 +8,27 @@
> [...]
>      rev = "refs/tags/v${version}";
> -    hash = "sha256-nGWffQAXlnKiWBUnSo/IKGdWsLdwLr9N4jAURcVGfj8=";
> +    hash = "sha256-+aRq+zwnoHy+kXerFCw1b46OHmWDDpyOiBRu4IvYAQg=";
>    };
> 
>    postPatch = ''
>      sed -i 's/hatch-vcs >=0.3.0,<0.4/hatch-vcs >=0.3.0/' pyproject.toml
> +    sed -i 's/Pillow>=8.1.2,<11/Pillow>=8.1.2/' pyproject.toml

I had tried that before. However, it doesn't seem to work.
```
Creating a wheel...
* Getting build dependencies for wheel...

ERROR Missing dependencies:
        hatch-vcs<0.4,>=0.3.0
error: builder for '/nix/store/6q5m91l5pcisva8l7ng8hm03wyir5fak-labelle-1.3.2.drv' failed with exit code 1;
```
Here is what I tried:
```
  #postPatch = ''
  #  sed -i 's/hatch-vcs >=0.3.0,<0.4/hatch-vcs >=0.3.0/' pyproject.toml
  #  sed -i 's/Pillow>=8.1.2,<11/Pillow>=8.1.2/' pyproject.toml
  #'';

  buildInputs = [ qt6.qtwayland ];

  nativeBuildInputs = [
    python3Packages.pythonRelaxDepsHook
    qt6.wrapQtAppsHook
    python3Packages.hatchling
    python3Packages.hatch-fancy-pypi-readme
    python3Packages.hatch-vcs
    copyDesktopItems
  ];

  pythonRelaxDeps = [
    "hatch-vcs"
    "Pillow"
  ];
```
Any idea?
