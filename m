From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent-nox: init
Date: Wed, 28 Aug 2024 15:52:23 +0000
Message-ID: <337109.rc1734932287@nixpkgs.nixlore.dev>
In-Reply-To: <337109.patch.57805cab6449@nixpkgs.nixlore.dev>
References: <337109@nixpkgs.nixlore.dev> <337109.patch.57805cab6449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337109#discussion_r1734932287
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbittorrent-nox.md b/nixos/modules/services/torrent/qbittorrent-nox.md
> @@ -0,0 +1,20 @@
> [...]
> +  enable = true;
> +
> +  # This directory is where application info is saved.
> +  dataDir = "path/to/share"
> +
> +  user = "root";
> +  openFirewall = true;
> +};

```suggestion
services.qbittorrent-nox = {
  enable = true;
  port = 8080; # port for the web ui
  openFirewall = true; # expose the web ui port (optional)
};
```
This should be good enough to get started and it's an actually working example, ready to be copy-pasted.
Also, please consider changing `port` to `webuiPort`.
