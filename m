From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocenaudio: fix desktop file
Date: Thu, 18 Jan 2024 00:18:05 +0000
Message-ID: <281535.rc1456660659@nixpkgs.nixlore.dev>
In-Reply-To: <281535.patch.948af8a6c84e@nixpkgs.nixlore.dev>
References: <281535@nixpkgs.nixlore.dev> <281535.patch.948af8a6c84e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281535#discussion_r1456660659
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/ocenaudio/package.nix b/pkgs/by-name/oc/ocenaudio/package.nix
> @@ -42,6 +42,11 @@ stdenv.mkDerivation rec {
>      dpkg -x $src $out
>      cp -av $out/opt/ocenaudio/* $out
>      rm -rf $out/opt
> +    mv $out/usr/share $out/share
> +    rm -rf $out/usr
> +    substituteInPlace $out/share/applications/ocenaudio.desktop \
> +      --replace "/opt/ocenaudio/bin/ocenaudio" "ocenaudio"
> +    mkdir -p $out/share/doc && mv $out/bin/ocenaudio_license.txt $out/share/doc/

The convention seems to be `$out/share/licenses/ocenaudio/LICENSE`
