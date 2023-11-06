From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: Set systemd unit to restart on-failure
Date: Mon, 06 Nov 2023 18:10:20 +0000
Message-ID: <265465.rc1383761750@nixpkgs.nixlore.dev>
In-Reply-To: <265465.rc1383743640@nixpkgs.nixlore.dev>
References: <265465@nixpkgs.nixlore.dev> <265465.rc1383743640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265465#discussion_r1383761750
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
> @@ -376,7 +376,7 @@ in
>          ReadWriteDirectories = cfg.dataDir;
>          StateDirectory = mkIf (cfg.dataDir == "/var/lib/caddy") [ "caddy" ];
>          LogsDirectory = mkIf (cfg.logDir == "/var/log/caddy") [ "caddy" ];
> -        Restart = "on-abnormal";
> +        Restart = "on-failure";

A quick `grep` of the web-servers directory shows that every other one does this. And the linked PR in that comment also states:

> If systemd cannot conditionally employ restart logic, then restarting very calmly with some good pauses between restarts, and not retrying more than a few times in a given period, is an acceptable second place.


> For example, if there's a rogue/buggy plugin that causes the main goroutine to panic on some unlikely condition 17 days after starting, then the process should be restarted to keep sites online.

Which is precisely what systemd does with this setting.
