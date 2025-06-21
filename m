From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Sat, 21 Jun 2025 07:36:17 +0000
Message-ID: <287923.c2993422514@nixpkgs.nixlore.dev>
In-Reply-To: <287923@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#issuecomment-2993422514
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Add an option to only open the tormenting port, Because I access qBittorrent through a reverse proxy and I don't have to open the webui port

Thanks for the suggestion. At the moment the main focus is to get this merged, instead of making major changes. See the reply of the author a couple of messages back.  For now you could of course disable the `openFirewall` option and add your own firewall rule for the torrenting port without that much effort:  `networking.firewall.allowedTCPPorts =
      config.services.qbittorrent.torrentingPort`

In my opinion `openFirewall` option is just a simple option which does not account for all network setups. Personally I also use a reverse proxy and open the torrenting port via my VPN for example.

With all that said, if you already though of a nice ux to open just one port of the two feel free to share.
