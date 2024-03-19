From: "FriedrichAltheide" <FriedrichAltheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: guest additions resize & clipboard fixes
Date: Tue, 19 Mar 2024 13:50:48 +0000
Message-ID: <290122.rc1530410770@nixpkgs.nixlore.dev>
In-Reply-To: <290122.rc1530115386@nixpkgs.nixlore.dev>
References: <290122@nixpkgs.nixlore.dev> <290122.rc1530115386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290122#discussion_r1530410770
X-GitHub-Login: FriedrichAltheide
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

Unfortunately it is. When testing it happened quite often that the graphical session was not yet ready. Or at least not in a state that the guest additions could start.
