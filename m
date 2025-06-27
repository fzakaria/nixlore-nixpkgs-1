From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: nixos/openthread-border-router
Date: Fri, 27 Jun 2025 01:27:38 +0000
Message-ID: <417435.rc2170463717@nixpkgs.nixlore.dev>
In-Reply-To: <417435.patch.8879a065d772@nixpkgs.nixlore.dev>
References: <417435@nixpkgs.nixlore.dev> <417435.patch.8879a065d772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417435#discussion_r2170463717
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/openthread-border-router/default.nix b/nixos/modules/services/home-automation/openthread-border-router/default.nix
> @@ -0,0 +1,313 @@
> [...]
> +            RestartSec = 5;
> +            RestartPreventExitStatus = "SIGKILL";
> +          };
> +          requires = [ "otbr.service" ];
> +          after = [ "otbr.service" ];
> +          wantedBy = [ "multi-user.target" ];
> +          path = [ otbr ];
> +          script = "${otbr}/bin/otbr-web -d ${builtins.toString cfg.logLevel} -I ${threadInterface} -a ${cfg.web.listenAddress} -p ${builtins.toString cfg.web.listenPort}";

Use `serviceConfig.ExecStart` with `utils.escapeSystemdExecString` instead. With `script` you needlessly create a shell script indirection.
