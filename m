From: "noiioiu" <noiioiu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.snappy: init at 3.2
Date: Sun, 22 Jun 2025 02:38:17 +0000
Message-ID: <415184.rc2160204324@nixpkgs.nixlore.dev>
In-Reply-To: <415184.rc2159790236@nixpkgs.nixlore.dev>
References: <415184@nixpkgs.nixlore.dev> <415184.rc2159790236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415184#discussion_r2160204324
X-GitHub-Login: noiioiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tkinter-gl/default.nix b/pkgs/development/python-modules/tkinter-gl/default.nix
> @@ -20,7 +23,18 @@ buildPythonPackage rec {
> [...]
> +  dependencies = [
> +    tkinter
> +    pyopengl
> +  ];
> +
> +  postInstall = ''
> +    cp -r src/tkinter_gl/tk $out/${python.sitePackages}/tkinter_gl/
> +    patchelf --set-rpath ${lib.makeLibraryPath [ libGL ]} \

I created a package for tkgl and added it as a dependency of tkinter-gl instead of patching the compiled ones, the tests still run.
