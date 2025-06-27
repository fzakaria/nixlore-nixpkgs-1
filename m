From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: nixos/openthread-border-router
Date: Fri, 27 Jun 2025 09:03:53 +0000
Message-ID: <417435.rc2171323634@nixpkgs.nixlore.dev>
In-Reply-To: <417435.rc2170459182@nixpkgs.nixlore.dev>
References: <417435@nixpkgs.nixlore.dev> <417435.rc2170459182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417435#discussion_r2171323634
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/openthread-border-router/default.nix b/nixos/modules/services/home-automation/openthread-border-router/default.nix
> @@ -0,0 +1,313 @@
> [...]
> +        systemd.services.otbr-web = lib.mkIf cfg.web.enable {
> +          serviceConfig = {
> +            AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
> +            CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];
> +            Restart = "on-failure";
> +            RestartSec = 5;
> +            RestartPreventExitStatus = "SIGKILL";
> +          };

Yeah, I'm definitely going to clamp it down.
