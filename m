From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/beszel: init
Date: Fri, 03 Oct 2025 08:41:34 +0000
Message-ID: <380731.rc2401228208@nixpkgs.nixlore.dev>
In-Reply-To: <380731.rc2372267768@nixpkgs.nixlore.dev>
References: <380731@nixpkgs.nixlore.dev> <380731.rc2372267768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380731#discussion_r2401228208
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/beszel-agent.nix b/nixos/modules/services/monitoring/beszel-agent.nix
> @@ -0,0 +1,104 @@
> [...]
> +
> +      wantedBy = [ "multi-user.target" ];
> +      wants = [ "network-online.target" ];
> +      after = [ "network-online.target" ];
> +
> +      environment = cfg.environment;
> +      path =
> +        cfg.extraPath

> `or (builtins.elem "modesetting" config.services.xserver.videoDrivers)`

wouldn't this match nvidia as well?
