From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/caddy: Caddy puts state in /var/lib/caddy/{.local/share/caddy,.config/caddy}
Date: Thu, 13 Jun 2024 02:33:01 +0000
Message-ID: <289153.c2164237979@nixpkgs.nixlore.dev>
In-Reply-To: <289153@nixpkgs.nixlore.dev>
References: <289153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289153#issuecomment-2164237979
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found that you can actually configure data dir location from the config: https://caddyserver.com/docs/caddyfile/options#storage
So you can do for example `storage file_system {$STATE_DIRECTORY}` 
or `storage file_system ${config.services.caddy.dataDir}`
Although it still creates `/var/lib/caddy/.local/share/caddy/instance.uuid`
and `/var/lib/caddy/.config/caddy/autosave.json` for some dubious reason.
Has downside that it would require user to configure it too if he specifies `services.caddy.configFile`
