From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: guest additions resize & clipboard fixes
Date: Tue, 19 Mar 2024 10:37:23 +0000
Message-ID: <290122.rc1530115386@nixpkgs.nixlore.dev>
In-Reply-To: <290122.patch.f0887fa04002@nixpkgs.nixlore.dev>
References: <290122@nixpkgs.nixlore.dev> <290122.patch.f0887fa04002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290122#discussion_r1530115386
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/virtualbox-guest.nix b/nixos/modules/virtualisation/virtualbox-guest.nix
> @@ -9,6 +9,28 @@ let
> [...]
> +    # The graphical session may not be ready when starting the service
> +    # Hence, check if the DISPLAY env var is set, otherwise fail, wait and retry again
> +    startLimitBurst = 20;
> +
> +    unitConfig.ConditionVirtualization = cfg.conditionVirtualization;
> +
> +    # Check if the display environment is ready, otherwise fail
> +    preStart = "${pkgs.bash}/bin/bash -c \"if [ -z $DISPLAY ]; then exit 1; fi\"";

This should really not be necessary? graphical-session.target should be reached only after DISPLAY is set.
