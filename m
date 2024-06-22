From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: a huge refactor
Date: Sat, 22 Jun 2024 04:55:25 +0000
Message-ID: <299600.rc1649561594@nixpkgs.nixlore.dev>
In-Reply-To: <299600.rc1649249961@nixpkgs.nixlore.dev>
References: <299600@nixpkgs.nixlore.dev> <299600.rc1649249961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299600#discussion_r1649561594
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

For some reason I don't understand vlc ends up depending on the one with pname systemd-minimal-libs, and the other paths to that are vlc->qtbase->systemd, vlc->ffmpeg->SDL2->systemd, vlc->libmtp->libusb->systemd, vlc->samba->systemd (the regular variant this time), vlc->gtk+3->at-spi2-core->systemd (the regular one too). And that's with *really* conservative counting (only looking at the shortest paths and counting Qt as one).
