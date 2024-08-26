From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent-nox: init
Date: Mon, 26 Aug 2024 15:58:53 +0000
Message-ID: <337109.rc1731461859@nixpkgs.nixlore.dev>
In-Reply-To: <337109.rc1730426272@nixpkgs.nixlore.dev>
References: <337109@nixpkgs.nixlore.dev> <337109.rc1730426272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337109#discussion_r1731461859
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbittorrent-nox.nix b/nixos/modules/services/torrent/qbittorrent-nox.nix
> @@ -0,0 +1,108 @@
> [...]
> +        serviceConfig = {
> +          Type = "simple";
> +          User = cfg.user;
> +          Group = cfg.group;
> +
> +          ExecStart = "${cfg.package}/bin/qbittorrent-nox";
> +          # To prevent "Quit & shutdown daemon" from working; we want systemd to manage it!
> +          Restart = "on-success";

> It was to stop the quit option that would kill the service. I'm not sure if setting it to `on-failure` is better?

`always` should do what you want and also handle crash case
