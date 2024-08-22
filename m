From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tauon: fix build, cleanup package
Date: Thu, 22 Aug 2024 21:21:35 +0000
Message-ID: <336391.rc1727852792@nixpkgs.nixlore.dev>
In-Reply-To: <336391.rc1725696706@nixpkgs.nixlore.dev>
References: <336391@nixpkgs.nixlore.dev> <336391.rc1725696706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336391#discussion_r1727852792
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/tauon/default.nix b/pkgs/applications/audio/tauon/default.nix
> @@ -46,26 +46,21 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -
> -    substituteInPlace extra/tauonmb.desktop --replace 'Exec=/opt/tauon-music-box/tauonmb.sh' 'Exec=${placeholder "out"}/bin/tauon'
> +    substituteInPlace extra/tauonmb.desktop --replace-fail 'Exec=/opt/tauon-music-box/tauonmb.sh' 'Exec=${placeholder "out"}/bin/tauon'
>    '';
>  
>    postBuild = ''
> -    ./compile-phazor.sh
> +    bash ./compile-phazor.sh

I figured, it out, the issue is that `stdenv.cc.targetPrefix` is empty, so the script tries to execute `cc` instead of `gcc`! I don't touch much of the C build stuff manually, is this patch actually needed?
