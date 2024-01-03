From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] watchdogd: init at 4.0; add module
Date: Wed, 03 Jan 2024 22:11:25 +0000
Message-ID: <264552.rc1441012800@nixpkgs.nixlore.dev>
In-Reply-To: <264552.patch.58cbe00eb63f@nixpkgs.nixlore.dev>
References: <264552@nixpkgs.nixlore.dev> <264552.patch.58cbe00eb63f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264552#discussion_r1441012800
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/watchdogd.nix b/nixos/modules/services/monitoring/watchdogd.nix
> @@ -0,0 +1,113 @@
> [...]
> +  in mkIf cfg.enable {
> +    environment.systemPackages = [ cfg.package ];
> +
> +    # Create the service.
> +    systemd.services.watchdogd = {
> +      wantedBy = [ "multi-user.target" ];
> +      description = "Advanced system & process supervisor";
> +      restartTriggers = [ watchdogdConf ];

I do think nixos-rebuild will restart the process whenever the unit changes, and the unit changes anytime this file changes due to the command in `ExecStart`. So this is probably superfluous. Probably not a big deal though.
