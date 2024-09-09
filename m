From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpegthumbnailer: Make thumbnailer file point to absolute path
Date: Mon, 09 Sep 2024 07:16:22 +0000
Message-ID: <340624.rc1749698786@nixpkgs.nixlore.dev>
In-Reply-To: <340624.patch.8dcc6f23e342@nixpkgs.nixlore.dev>
References: <340624@nixpkgs.nixlore.dev> <340624.patch.8dcc6f23e342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340624#discussion_r1749698786
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpegthumbnailer/default.nix b/pkgs/development/libraries/ffmpegthumbnailer/default.nix
> @@ -39,6 +39,11 @@ stdenv.mkDerivation rec {
>        --replace '$'{exec_prefix}/@CMAKE_INSTALL_LIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@
>    '';
>  
> +  postInstall = ''
> +    substituteInPlace $out/share/thumbnailers/ffmpegthumbnailer.thumbnailer \
> +      --replace-fail 'ffmpegthumbnailer' "$out/bin/ffmpegthumbnailer"

We should probably replace `=ffmpegthumbnailer`, otherwise this will get silently broken if the project switches to absolute path.
