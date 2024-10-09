From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] upower: Upgrade to 1.90.6 and extend CriticalPowerActions
Date: Wed, 09 Oct 2024 19:28:45 +0000
Message-ID: <341086.rc1794121545@nixpkgs.nixlore.dev>
In-Reply-To: <341086.patch.e81102472a7e@nixpkgs.nixlore.dev>
References: <341086@nixpkgs.nixlore.dev> <341086.patch.e81102472a7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341086#discussion_r1794121545
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/upower.nix b/nixos/modules/services/hardware/upower.nix
> @@ -179,24 +179,59 @@ in
> [...]
> +          let
> +            riskyActions = [
> +              "Suspend"
> +              "Ignore"
> +            ];
> +            riskyActionEnabled = elem cfg.criticalPowerAction riskyActions;
> +          in
> +          !cfg.allowRiskyCriticalPowerAction && riskyActionEnabled;

nit, feel free to ignore: would this be cleaner written as `riskyActionEnabled -> cfg.allowRiskyCriticalPowerAction`? I think it's the same boolean logic, and reads a bit more nicely ("if a risky action is enabled, then we must allow risky actions").
