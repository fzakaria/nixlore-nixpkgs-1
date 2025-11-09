From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.snappy: init at 3.2
Date: Sun, 09 Nov 2025 05:16:12 +0000
Message-ID: <415184.rc2507610983@nixpkgs.nixlore.dev>
In-Reply-To: <415184.patch.89530810e6de@nixpkgs.nixlore.dev>
References: <415184@nixpkgs.nixlore.dev> <415184.patch.89530810e6de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415184#discussion_r2507610983
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tkinter-gl/default.nix b/pkgs/development/python-modules/tkinter-gl/default.nix
> @@ -18,10 +21,30 @@ buildPythonPackage rec {
> [...]
>  
> +  postInstall =
> +    let
> +      pkgDir = "$out/${python.sitePackages}/tkinter_gl/tk";
> +    in
> +    ''
> +      mkdir -p ${pkgDir}
> +      ln -s ${tkgl}/lib/* ${pkgDir}

```suggestion
      ln -s ${tkgl}/lib/Tkgl* ${pkgDir}
```
Doesn't hurt to be more specific.
