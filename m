From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: a huge refactor
Date: Fri, 21 Jun 2024 17:20:18 +0000
Message-ID: <299600.rc1649241878@nixpkgs.nixlore.dev>
In-Reply-To: <299600.patch.125be154a176@nixpkgs.nixlore.dev>
References: <299600@nixpkgs.nixlore.dev> <299600.patch.125be154a176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299600#discussion_r1649241878
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vl/vlc/package.nix b/pkgs/by-name/vl/vlc/package.nix
> @@ -1,106 +1,110 @@
> [...]
> +  wrapGAppsHook3,
> +  writeShellScript,
> +  xcbutilkeysyms,
> +  zlib,
> +  # Boolean flags
> +  enableLive555 ? (!stdenv.hostPlatform.isAarch && !onlyLibVLC),
> +  chromecastSupport ? true,
> +  enableLibmicrodns ? chromecastSupport,

Is this useful without chromecast? If yes, then we should probably default to true here. If no, then it should not be a separate flag.
