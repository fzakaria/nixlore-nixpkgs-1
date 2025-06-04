From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Wed, 04 Jun 2025 16:45:07 +0000
Message-ID: <361571.rc2127031379@nixpkgs.nixlore.dev>
In-Reply-To: <361571.patch.8f5d24c1b2a4@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev> <361571.patch.8f5d24c1b2a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571#discussion_r2127031379
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pihole-ftl-setup-script.nix b/nixos/modules/services/networking/pihole-ftl-setup-script.nix
> @@ -0,0 +1,82 @@
> [...]
> +  pihole="${lib.getExe pihole}"
> +  jq="${lib.getExe pkgs.jq}"
> +
> +  # If the database doesn't exist, it needs to be created with gravity.sh
> +  if [ ! -f '${cfg.stateDirectory}'/gravity.db ]; then
> +    $pihole -g
> +    # Send SIGRTMIN to FTL, which makes it reload the database, opening the newly created one
> +    ${pkgs.procps}/bin/kill -s SIGRTMIN $(systemctl show --property MainPID --value ${config.systemd.services.pihole-ftl.name})

```suggestion
    ${lib.getExe' pkgs.procps "kill"} -s SIGRTMIN $(systemctl show --property MainPID --value ${config.systemd.services.pihole-ftl.name})
