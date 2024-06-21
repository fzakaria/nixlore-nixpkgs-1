From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: a huge refactor
Date: Fri, 21 Jun 2024 20:25:46 +0000
Message-ID: <299600.rc1649399830@nixpkgs.nixlore.dev>
In-Reply-To: <299600.rc1649256213@nixpkgs.nixlore.dev>
References: <299600@nixpkgs.nixlore.dev> <299600.rc1649256213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299600#discussion_r1649399830
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vl/vlc/package.nix b/pkgs/by-name/vl/vlc/package.nix
> @@ -1,106 +1,110 @@
> [...]
> +  zlib,
> +  # Boolean flags
> +  enableLive555 ? (!stdenv.hostPlatform.isAarch && !onlyLibVLC),
> +  chromecastSupport ? true,
> +  enableLibmicrodns ? chromecastSupport,
> +  enableProtobuf ? chromecastSupport,
> +  enableSystemd ? true,
> +  enableVdpau ? true,

TIL that AMD supports VDPAU too. Interestingly VLC tries to load `libvdpau_nvidia.so`, fails and then plays the video properly. When I set `VDPAU_DRIVER=radeonsi` I get the same "buffer deadlock prevented" error and a black screen. If it matters, this is an integrated GPU without hardware support for AV1.
