From: "sokai" <sokai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustdesk-server: Can not set ENV variables
Date: Wed, 05 Feb 2025 19:51:05 +0000
Message-ID: <366549.c2637887826@nixpkgs.nixlore.dev>
In-Reply-To: <366549@nixpkgs.nixlore.dev>
References: <366549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366549#issuecomment-2637887826
X-GitHub-Login: sokai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @gaelreyrol !

I switched my config from:

`systemd.services.rustdesk-signal.serviceConfig.Environment = "ALWAYS_USE_RELAY=Y";`

to [`systemd.services.<name>.environment`](https://search.nixos.org/options?channel=24.11&show=systemd.services.<name>.environment):

`systemd.services.rustdesk-signal.environment.ALWAYS_USE_RELAY = "Y";`

and it worked (too). I got the positive log output

`Feb 05 19:45:36 host hbbs[1943400]: [2025-02-05 19:45:36.430267 +00:00] INFO [src/rendezvous_server.rs:153] ALWAYS_USE_RELAY=Y`

_#welldone_ + BR
