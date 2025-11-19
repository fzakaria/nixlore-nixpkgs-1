From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.snappy: init at 3.2
Date: Wed, 19 Nov 2025 23:26:48 +0000
Message-ID: <415184.rc2543866842@nixpkgs.nixlore.dev>
In-Reply-To: <415184.patch.89530810e6de@nixpkgs.nixlore.dev>
References: <415184@nixpkgs.nixlore.dev> <415184.patch.89530810e6de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415184#discussion_r2543866842
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tkinter-gl/default.nix b/pkgs/development/python-modules/tkinter-gl/default.nix
> @@ -18,10 +20,28 @@ buildPythonPackage rec {
> [...]
> +  prePatch = ''
> +    # Remove compiled TkGL, we compile it ourselves
> +    rm -r src/tkinter_gl/tk
> +    # Platform-specific directories are only necessary when using compiled TkGL
> +    substituteInPlace src/tkinter_gl/__init__.py \
> +      --replace-fail "pkg_dir = os.path.join(__path__[0], 'tk', sys.platform,)" \
> +                     "pkg_dir = os.path.join(__path__[0], 'tk')"
> +  '';

```suggestion
  postPatch = ''
    # Remove compiled TkGL, we compile it ourselves
    rm -r src/tkinter_gl/tk
    # Platform-specific directories are only necessary when using compiled TkGL
    substituteInPlace src/tkinter_gl/__init__.py \
      --replace-fail "pkg_dir = os.path.join(__path__[0], 'tk', sys.platform,)" \
                     "pkg_dir = os.path.join(__path__[0], 'tk')"
  '';
```
