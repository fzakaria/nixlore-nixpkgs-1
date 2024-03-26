From: "FriedrichAltheide" <FriedrichAltheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: guest additions resize & clipboard fixes
Date: Tue, 26 Mar 2024 10:45:38 +0000
Message-ID: <290122.rc1538991693@nixpkgs.nixlore.dev>
In-Reply-To: <290122.rc1530115386@nixpkgs.nixlore.dev>
References: <290122@nixpkgs.nixlore.dev> <290122.rc1530115386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290122#discussion_r1538991693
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

Well, I started a VM. And on some starts the error occurred, on some it did not. Hence, I wrote this check. Since the check virtualbox starts as expected every time.

This should not be a blocker for this PR, right?
