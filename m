From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent-nox: init
Date: Fri, 30 Aug 2024 15:03:14 +0000
Message-ID: <337109.rc1738878622@nixpkgs.nixlore.dev>
In-Reply-To: <337109.rc1738109721@nixpkgs.nixlore.dev>
References: <337109@nixpkgs.nixlore.dev> <337109.rc1738109721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337109#discussion_r1738878622
X-GitHub-Login: nevivurn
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

local-fs.target should be already pulled in by all services unless `DefaultDependencies=no`.
We are still missing `Wants=network-online.target`.

From `systemd.special(7)`:

> Units that strictly require a configured network connection should pull in network-online.target (via a Wants= type dependency) and order themselves after it. This target unit is intended to pull in a service that delays further execution until the network is sufficiently set up. What precisely this requires is left to the implementation of the network managing service.
