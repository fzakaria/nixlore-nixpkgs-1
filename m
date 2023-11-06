From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: Set systemd unit to restart on-failure
Date: Mon, 06 Nov 2023 17:58:33 +0000
Message-ID: <265465.rc1383743640@nixpkgs.nixlore.dev>
In-Reply-To: <265465.patch.79e7841ff70d@nixpkgs.nixlore.dev>
References: <265465@nixpkgs.nixlore.dev> <265465.patch.79e7841ff70d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265465#discussion_r1383743640
X-GitHub-Login: jian-lin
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

Should `Restart` be set in Nixpkgs?  The upstream [intentionally](https://github.com/caddyserver/dist/pull/77#issuecomment-947837243) do not add it.
