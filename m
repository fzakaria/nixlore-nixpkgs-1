From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent-nox: init
Date: Wed, 28 Aug 2024 15:53:58 +0000
Message-ID: <337109.rc1734934471@nixpkgs.nixlore.dev>
In-Reply-To: <337109.rc1734932287@nixpkgs.nixlore.dev>
References: <337109@nixpkgs.nixlore.dev> <337109.rc1734932287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337109#discussion_r1734934471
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

So I'm a new NixOS user, and I used this nix snippet... I somehow figured out that I need to open http://localhost:8080/ (thanks for the hint about the port number, yay!), and I was greeted with a login page. What should I enter there? Some Googling shows that I should probably check the logs. But how do I do that exactly? A weird voice in my head dictates, letter by letter, `journalctl -u qbittorrent-nox.service`. Ah yes, thank you! It turns out "admin/[whatever is generated]" is what I should enter here.

This kind of information should be included in this document to be useful for a wider audience.
