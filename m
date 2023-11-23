From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: Set systemd unit to restart on-failure
Date: Thu, 23 Nov 2023 22:15:31 +0000
Message-ID: <265465.rc1403765124@nixpkgs.nixlore.dev>
In-Reply-To: <265465.patch.79e7841ff70d@nixpkgs.nixlore.dev>
References: <265465@nixpkgs.nixlore.dev> <265465.patch.79e7841ff70d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265465#discussion_r1403765124
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
> @@ -376,7 +376,9 @@ in
>          ReadWriteDirectories = cfg.dataDir;
>          StateDirectory = mkIf (cfg.dataDir == "/var/lib/caddy") [ "caddy" ];
>          LogsDirectory = mkIf (cfg.logDir == "/var/log/caddy") [ "caddy" ];
> -        Restart = "on-abnormal";
> +        Restart = "on-failure";
> +        RestartPreventExitStatus = 1;
> +        RestartSecs = "5s";

```suggestion
        RestartSec = "5s";
```

Typo (my bad, didn't catch that in my original review)
See https://www.freedesktop.org/software/systemd/man/latest/systemd.service.html#RestartSec=

Do you want to fix it or should I? :)
