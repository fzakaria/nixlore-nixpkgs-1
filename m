From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jaxlib-bin: cudatoolkit -> redist packages
Date: Tue, 20 Feb 2024 05:44:21 +0000
Message-ID: <288829.rc1495271402@nixpkgs.nixlore.dev>
In-Reply-To: <288829.rc1493920414@nixpkgs.nixlore.dev>
References: <288829@nixpkgs.nixlore.dev> <288829.rc1493920414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288829#discussion_r1495271402
X-GitHub-Login: samuela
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

thanks for the pointer! done in https://github.com/NixOS/nixpkgs/pull/288829/commits/478d57de9fb84a69950fcb9876a63483108972af
