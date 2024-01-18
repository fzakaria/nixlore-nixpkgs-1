From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocenaudio: fix desktop file
Date: Thu, 18 Jan 2024 10:24:47 +0000
Message-ID: <281535.rc1457235779@nixpkgs.nixlore.dev>
In-Reply-To: <281535.patch.948af8a6c84e@nixpkgs.nixlore.dev>
References: <281535@nixpkgs.nixlore.dev> <281535.patch.948af8a6c84e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281535#discussion_r1457235779
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/ocenaudio/package.nix b/pkgs/by-name/oc/ocenaudio/package.nix
> @@ -42,6 +42,12 @@ stdenv.mkDerivation rec {
> [...]
>      cp -av $out/opt/ocenaudio/* $out
>      rm -rf $out/opt
> +    mv $out/usr/share $out/share
> +    rm -rf $out/usr
> +    substituteInPlace $out/share/applications/ocenaudio.desktop \
> +      --replace "/opt/ocenaudio/bin/ocenaudio" "ocenaudio"
> +    mkdir -p $out/share/licenses/ocenaudio
> +    mv $out/bin/ocenaudio_license.txt $out/share/licenses/ocenaudio/LICENSE

That's a weird place to have the license originate from, but it is indeed correct.
