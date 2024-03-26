From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin: setup hook to fix dylib references
Date: Tue, 26 Mar 2024 16:06:00 +0000
Message-ID: <299088.rc1539564610@nixpkgs.nixlore.dev>
In-Reply-To: <299088.patch.da7b2cf18ddc@nixpkgs.nixlore.dev>
References: <299088@nixpkgs.nixlore.dev> <299088.patch.da7b2cf18ddc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299088#discussion_r1539564610
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mupdf/default.nix b/pkgs/applications/misc/mupdf/default.nix
> @@ -166,11 +170,7 @@ stdenv.mkDerivation rec {
> [...]
>  
>      moveToOutput "bin" "$bin"
> -  '' + (lib.optionalString (stdenv.isDarwin) ''
> -    for exe in $bin/bin/*; do
> -      install_name_tool -change build/shared-release/libmupdf.dylib $out/lib/libmupdf.dylib "$exe"
> -    done
> -  '') + (lib.optionalString (enableX11 || enableGL) ''
> +  '' + (lib.optionalString (enableX11 || enableGL) ''

POC of my PR. This is how you can use it, this is what people won't have to do manually anymore.
