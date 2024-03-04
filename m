From: "stuebinm" <stuebinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mollysocket: init at 1.3.0, nixos/mollysocket: init
Date: Mon, 04 Mar 2024 22:51:41 +0000
Message-ID: <278981.rc1511899055@nixpkgs.nixlore.dev>
In-Reply-To: <278981.patch.078994248a1e@nixpkgs.nixlore.dev>
References: <278981@nixpkgs.nixlore.dev> <278981.patch.078994248a1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278981#discussion_r1511899055
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mollysocket.nix b/nixos/modules/services/misc/mollysocket.nix
> @@ -0,0 +1,105 @@
> [...]
> +        capabilities = [ "" ] ++ optionals (cfg.settings.port < 1024) [ "CAP_NET_BIND_SERVICE" ];
> +      in {
> +        ExecStart = "${lib.getExe pkgs.mollysocket} -c ${configuration} server";
> +        KillSignal = "SIGINT";
> +        Restart = "on-failure";
> +        StateDirectory = "mollysocket";
> +        TimeoutStopSec = 5;
> +        WorkingDirectory = "/var/lib/mollysocket";

How is this directory created? (maybe I'm missing something here, but afaik this would fail to start. perhaps you could add a tmpfiles rule?)

It might also be worth it to expose a `stateDir` option for this, which would be useful e.g. in case `/var/lib` is not on a persistent file system.
