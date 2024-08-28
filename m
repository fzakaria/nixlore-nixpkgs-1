From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent-nox: init
Date: Wed, 28 Aug 2024 19:26:23 +0000
Message-ID: <337109.rc1735185835@nixpkgs.nixlore.dev>
In-Reply-To: <337109.rc1735131343@nixpkgs.nixlore.dev>
References: <337109@nixpkgs.nixlore.dev> <337109.rc1735131343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337109#discussion_r1735185835
X-GitHub-Login: Redhawk18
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

I disagree, I added it here because I had problems with sonarr being unable to have permissions to hardlink files because it did not have rw permissions to qbittorrent's downloads folder. For sure I have a skill issue with linux permissions but having everything under root makes it easier at first.
