From: "igor-ramazanov" <igor-ramazanov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/headplane: init module, 0.6.1
Date: Tue, 25 Nov 2025 23:03:35 +0000
Message-ID: <398667.rc2561840799@nixpkgs.nixlore.dev>
In-Reply-To: <398667.rc2047062303@nixpkgs.nixlore.dev>
References: <398667@nixpkgs.nixlore.dev> <398667.rc2047062303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398667#discussion_r2561840799
X-GitHub-Login: igor-ramazanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headplane.nix b/nixos/modules/services/networking/headplane.nix
> @@ -0,0 +1,108 @@
> [...]
> +
> +      environment = agentEnv;
> +
> +      serviceConfig = {
> +        User = config.services.headscale.user;
> +        Group = config.services.headscale.group;
> +
> +        ExecStart = "${pkgs.headplane-agent}/bin/hp_agent";

Thanks, done. Also used `utils.escapeSystemdExecArgs` like in other services - seems like a good practice.
