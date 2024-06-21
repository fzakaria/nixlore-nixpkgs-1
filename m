From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: a huge refactor
Date: Fri, 21 Jun 2024 17:26:40 +0000
Message-ID: <299600.rc1649249961@nixpkgs.nixlore.dev>
In-Reply-To: <299600.patch.125be154a176@nixpkgs.nixlore.dev>
References: <299600@nixpkgs.nixlore.dev> <299600.patch.125be154a176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299600#discussion_r1649249961
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vl/vlc/package.nix b/pkgs/by-name/vl/vlc/package.nix
> @@ -1,106 +1,110 @@
> [...]
> +  xcbutilkeysyms,
> +  zlib,
> +  # Boolean flags
> +  enableLive555 ? (!stdenv.hostPlatform.isAarch && !onlyLibVLC),
> +  chromecastSupport ? true,
> +  enableLibmicrodns ? chromecastSupport,
> +  enableProtobuf ? chromecastSupport,
> +  enableSystemd ? true,

The code this enables is tiny, and disabling it does not remove systemd from the closure because (depending on how you count) there are at least 5 other paths.
