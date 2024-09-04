From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent-nox: init
Date: Wed, 04 Sep 2024 17:42:11 +0000
Message-ID: <337109.rc1744191612@nixpkgs.nixlore.dev>
In-Reply-To: <337109.rc1744027594@nixpkgs.nixlore.dev>
References: <337109@nixpkgs.nixlore.dev> <337109.rc1744027594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337109#discussion_r1744191612
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbittorrent-nox.nix b/nixos/modules/services/torrent/qbittorrent-nox.nix
> @@ -0,0 +1,106 @@
> [...]
> +      default = "/var/lib/qbittorrent-nox";
> +      description = "The directory where qBittorrent-nox stores its data files.";
> +    };
> +
> +    openFirewall = lib.mkOption {
> +      type = lib.types.bool;
> +      default = false;
> +      description = "Open services.qbittorrent-nox.port to the outside network.";

I mildly disagree here, at least on wording. The option (currently) only opens the webui port and not any other (not yet managed by this module) ports used by qbittorrent. We should be clear on exactly what we are opening up to external traffic in this case.
