From: "Strum355" <Strum355@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: a huge refactor
Date: Fri, 21 Jun 2024 18:29:13 +0000
Message-ID: <299600.rc1649305841@nixpkgs.nixlore.dev>
In-Reply-To: <299600.rc1649256213@nixpkgs.nixlore.dev>
References: <299600@nixpkgs.nixlore.dev> <299600.rc1649256213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299600#discussion_r1649305841
X-GitHub-Login: Strum355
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

Do you have an AMD GPU perhaps? I have this issue on that too
