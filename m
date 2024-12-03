From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpvScripts.webtorrent-mpv-hook: 1.4.1 -> 1.4.4
Date: Tue, 03 Dec 2024 17:17:26 +0000
Message-ID: <350461.rc1868116234@nixpkgs.nixlore.dev>
In-Reply-To: <350461.rc1810711529@nixpkgs.nixlore.dev>
References: <350461@nixpkgs.nixlore.dev> <350461.rc1810711529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350461#discussion_r1868116234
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

> No, the legacy NPM infra is the pain-in-the-ass one. Good luck and try to fix that.

Thanks, I was unaware: as said above, I'm very much not an npm expert.

> If anyone even cares about it, we should prohibit vendored dependencies at all

That would ideally be the case, and there are concerted efforts to do that in nixpkgs for some language ecosystems.

However, since the node ecosystem in nixpkgs isn't in a state where we can reasonably do this, embedding a custom drv here is an acceptable workaround.
