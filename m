From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jaxlib-bin: cudatoolkit -> redist packages
Date: Mon, 19 Feb 2024 01:52:59 +0000
Message-ID: <288829.rc1493920414@nixpkgs.nixlore.dev>
In-Reply-To: <288829.patch.2f4ac6f80307@nixpkgs.nixlore.dev>
References: <288829@nixpkgs.nixlore.dev> <288829.patch.2f4ac6f80307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288829#discussion_r1493920414
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/bin.nix b/pkgs/development/python-modules/jaxlib/bin.nix
> @@ -189,18 +189,13 @@ buildPythonPackage {
> [...]
>      shopt -s globstar
> 
>      for file in $out/**/*.so; do
>        rpath=$(patchelf --print-rpath $file)
> -      # For some reason `makeLibraryPath` on `cudatoolkit_11` maps to
> -      # <cudatoolkit_11.lib>/lib which is different from <cudatoolkit_11>/lib.
> -      patchelf --set-rpath "$rpath:${cudatoolkit}/lib:${lib.makeLibraryPath [ cudatoolkit.lib cudnn ]}" $file
> +      patchelf --set-rpath "$rpath:${cudaLibPath}" $file

I believe there is now an `--add-rpath` available
