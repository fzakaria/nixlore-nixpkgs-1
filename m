From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpvScripts.webtorrent-mpv-hook: 1.4.1 -> 1.4.4
Date: Thu, 28 Nov 2024 18:23:37 +0000
Message-ID: <350461.rc1862578541@nixpkgs.nixlore.dev>
In-Reply-To: <350461.rc1810711529@nixpkgs.nixlore.dev>
References: <350461@nixpkgs.nixlore.dev> <350461.rc1810711529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350461#discussion_r1862578541
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/webtorrent-mpv-hook.nix b/pkgs/applications/video/mpv/scripts/webtorrent-mpv-hook.nix
> @@ -4,18 +4,79 @@
> [...]
> +  pkg-config,
> +  openssl,
> +  libdatachannel,
> +  plog,
>  }:
>  
> +let
> +  # Modified from pkgs/by-name/ht/httptoolkit-server/package.nix

Thanks for the info.

I'm kind of leery of `mpvScripts.webtorrent-mpv-hook` having its own definition of `node-datachannel`: in addition to the maintenance burden, it creates concerns about keeping (this copy of) the library up-to-date, especially when it comes to security-critical fixes.

If you are volunteering to maintain it, I'd suggest shipping it in the `nodePackages` scope first, then reusing it in here: not only will it be easier to get reviews by experts on NPM-in-nixpkgs, but the usual automation (like [update scripts]) will be available and work as usual.

[update scripts]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#automatic-package-updates
