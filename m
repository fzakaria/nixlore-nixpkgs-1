From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Sat, 05 Apr 2025 19:46:24 +0000
Message-ID: <287923.rc2029955862@nixpkgs.nixlore.dev>
In-Reply-To: <287923.rc1934113472@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev> <287923.rc1934113472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#discussion_r2029955862
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbittorrent.nix b/nixos/modules/services/torrent/qbittorrent.nix
> @@ -0,0 +1,219 @@
> [...]
> +      default = null;
> +      type = nullOr port;
> +      description = "the port passed to qbittorrent via `--torrenting-port`";
> +    };
> +
> +    serverConfig = mkOption {
> +      default = null;
> +      type = unspecified;

I don't really want to bikeshed about this, but I don't see why there's even a debate here. NixOS is the distro for declarative config, why are we prioritizing mutable config?

And as I mentioned earlier, the merge behaviour (I'm talking about the module system merging, NOT config file merging from the app's perspective) _**is broken**_ with the current type, because `lib.types.unspecified` does not provide the correct behaviour.

CC @fsnkty as I didn't see your response on this topic.
