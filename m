From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: a huge refactor
Date: Fri, 21 Jun 2024 17:33:16 +0000
Message-ID: <299600.rc1649256213@nixpkgs.nixlore.dev>
In-Reply-To: <299600.patch.125be154a176@nixpkgs.nixlore.dev>
References: <299600@nixpkgs.nixlore.dev> <299600.patch.125be154a176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299600#discussion_r1649256213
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

I guess this is a workaround for https://github.com/NixOS/nixpkgs/issues/299174 ? I can't test this because I don't have an NVIDIA GPU, but if something is broken and cannot be fixed (which is obviously the preferred option), then disable it unconditionally or at least by default.
