From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent-nox: init
Date: Wed, 28 Aug 2024 18:35:57 +0000
Message-ID: <337109.rc1735131343@nixpkgs.nixlore.dev>
In-Reply-To: <337109.patch.57805cab6449@nixpkgs.nixlore.dev>
References: <337109@nixpkgs.nixlore.dev> <337109.patch.57805cab6449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337109#discussion_r1735131343
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbittorrent-nox.md b/nixos/modules/services/torrent/qbittorrent-nox.md
> @@ -0,0 +1,15 @@
> [...]
> +Options can be decleared like the following. On first start up check the logs with `journelctl -u qbittorrent-nox`, You'll need the temporary password to login to the webui as the admin account, Then you can go to the gear icon -> `Web UI` -> `Authentication` and change the password. [You can connect to the webui at port 8080 as shown in the example below.](http://localhost:8080/)
> +```nix
> +services.qbittorrent-nox = {
> +  enable = true;
> +
> +  port = 8080;
> +  openFirewall = true;
> +  user = "root";

Since this will likely be copy-pasted, it's better to either remove this line or replace it with a specific username.
