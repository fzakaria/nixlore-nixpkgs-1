From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Caddy nixos-rebuild switch fails when "admin off" is set
Date: Tue, 19 Dec 2023 23:54:26 +0000
Message-ID: <275516.c1863630538@nixpkgs.nixlore.dev>
In-Reply-To: <275516@nixpkgs.nixlore.dev>
References: <275516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275516#issuecomment-1863630538
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is expected behavior.

Excerpt from the documentation/description of [`services.caddy.enableReload`](https://search.nixos.org/options?channel=23.11&show=services.caddy.enableReload):

> [...] Note that enabling this option requires the [admin API](https://caddyserver.com/docs/caddyfile/options#admin) to not be turned off. [...]

I get that you might not want to have an admin API listening on `127.0.0.1:2019`.
But please note that you should also be able to use a unix socket (with proper permissions) for the admin API instead :)

So your options are (in no particular order):
- Set `services.caddy.enableReload = false;` and thus lose hot reload
- Configure Caddy to use a unix sockets for the admin API instead of TCPIP.
- Re-enable the admin API with TCPIP (probably not what you want).
