From: "francislavoie" <francislavoie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/caddy: Caddy puts state in /var/lib/caddy/{.local/share/caddy,.config/caddy}
Date: Thu, 13 Jun 2024 03:47:43 +0000
Message-ID: <289153.c2164307668@nixpkgs.nixlore.dev>
In-Reply-To: <289153@nixpkgs.nixlore.dev>
References: <289153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289153#issuecomment-2164307668
X-GitHub-Login: francislavoie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Although it still creates `/var/lib/caddy/.local/share/caddy/instance.uuid`
and `/var/lib/caddy/.config/caddy/autosave.json` for some dubious reason.

The former is because this is created _before_ the config is loaded, because it stores an random instance ID (created once, reused there-on) for tracking which Caddy instance is doing what in certain scenarios where Caddy is clustered. It's also important that it doesn't use the same networked storage if one is configured (e.g. Redis storage backend) because then all Caddy instances connected to Redis would be using the same instance ID, defeating the purpose of that. So it always uses the filesystem.

The latter (`autosave.json`) is stored in the _config storage_ directory, which does not follow _data storage_ config. See https://caddyserver.com/docs/conventions#file-locations which explains the difference. This file is Caddy's last config; this isn't particularly useful if you use a Caddyfile, but if you use Caddy's API for making config changes, it's vital to ensure you don't lose you config changes performed via the API, when Caddy restarts. You can turn this off with https://caddyserver.com/docs/caddyfile/options#persist-config if you want.
