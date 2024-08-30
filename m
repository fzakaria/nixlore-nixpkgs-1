From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent-nox: init
Date: Fri, 30 Aug 2024 14:12:12 +0000
Message-ID: <337109.rc1738756203@nixpkgs.nixlore.dev>
In-Reply-To: <337109.rc1738109721@nixpkgs.nixlore.dev>
References: <337109@nixpkgs.nixlore.dev> <337109.rc1738109721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337109#discussion_r1738756203
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbittorrent-nox.nix b/nixos/modules/services/torrent/qbittorrent-nox.nix
> @@ -0,0 +1,102 @@
> [...]
> +  config = lib.mkIf cfg.enable {
> +    networking.firewall = lib.mkIf cfg.openFirewall { allowedTCPPorts = [ cfg.port ]; };
> +
> +    systemd = {
> +      services.qbittorrent-nox = {
> +        description = "qBittorrent-nox service";
> +        documentation = [ "man:qbittorrent-nox(1)" ];
> +        after = [ "network.target" ];

[We have more options and a better system than they do](https://github.com/qbittorrent/qBittorrent/wiki/Running-qBittorrent-without-X-server-(WebUI-only,-systemd-service-set-up,-Ubuntu-15.04-or-newer))
