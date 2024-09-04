From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent-nox: init
Date: Wed, 04 Sep 2024 06:57:42 +0000
Message-ID: <337109.rc1743174999@nixpkgs.nixlore.dev>
In-Reply-To: <337109.patch.57805cab6449@nixpkgs.nixlore.dev>
References: <337109@nixpkgs.nixlore.dev> <337109.patch.57805cab6449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337109#discussion_r1743174999
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbittorrent-nox.nix b/nixos/modules/services/torrent/qbittorrent-nox.nix
> @@ -0,0 +1,106 @@
> [...]
> +        wants = [ "network-online.target" ];
> +        wantedBy = [ "multi-user.target" ];
> +
> +        serviceConfig = {
> +          User = cfg.user;
> +          Group = cfg.group;
> +
> +          ExecStart = "${cfg.package}/bin/qbittorrent-nox --webui-port=${toString cfg.port}";

We could use lib.getExe here
