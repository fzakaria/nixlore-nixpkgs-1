From: "itslychee" <itslychee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Thu, 20 Jun 2024 01:19:55 +0000
Message-ID: <287923.rc1646810524@nixpkgs.nixlore.dev>
In-Reply-To: <287923.patch.84d174e31287@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev> <287923.patch.84d174e31287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#discussion_r1646810524
X-GitHub-Login: itslychee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbittorrent.nix b/nixos/modules/services/torrent/qbittorrent.nix
> @@ -0,0 +1,202 @@
> [...]
> +      groups = mkIf (cfg.group == "qbittorrent") { qbittorrent = { }; };
> +    };
> +
> +    networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall (
> +      [ cfg.webuiPort ] ++ lib.optional (cfg.torrentingPort != null) cfg.torrentingPort
> +    );
> +  };
> +  meta.maintainers = with maintainers; [ nu-nu-ko ];

you should rebase this PR and change this to `fsnkty` as you've recently changed your maintainer entry.
