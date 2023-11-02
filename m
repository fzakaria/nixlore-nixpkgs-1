From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] watchdogd: init at 4.0; add module
Date: Thu, 02 Nov 2023 17:53:24 +0000
Message-ID: <264552.rc1380585656@nixpkgs.nixlore.dev>
In-Reply-To: <264552.rc1378354873@nixpkgs.nixlore.dev>
References: <264552@nixpkgs.nixlore.dev> <264552.rc1378354873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264552#discussion_r1380585656
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/watchdogd.nix b/nixos/modules/services/monitoring/watchdogd.nix
> @@ -0,0 +1,128 @@
> [...]
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [ cfg.package ];
> +
> +    # Create the service.
> +    systemd.services.watchdogd = {
> +      wantedBy = [ "multi-user.target" ];
> +      description = "Advanced system & process supervisor";
> +      path = [ cfg.package ];

Do I need to add the package to restartTriggers instead or will that happen automatically?
