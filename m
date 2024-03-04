From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mollysocket: init at 1.3.0, nixos/mollysocket: init
Date: Mon, 04 Mar 2024 23:57:34 +0000
Message-ID: <278981.rc1511954948@nixpkgs.nixlore.dev>
In-Reply-To: <278981.rc1511899055@nixpkgs.nixlore.dev>
References: <278981@nixpkgs.nixlore.dev> <278981.rc1511899055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278981#discussion_r1511954948
X-GitHub-Login: networkException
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

`StateDirectory` creates a directory for the service in `/var/lib`
