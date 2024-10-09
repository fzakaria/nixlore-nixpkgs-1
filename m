From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] upower: Upgrade to 1.90.6 and extend CriticalPowerActions
Date: Wed, 09 Oct 2024 19:48:51 +0000
Message-ID: <341086.rc1794142056@nixpkgs.nixlore.dev>
In-Reply-To: <341086.rc1794121545@nixpkgs.nixlore.dev>
References: <341086@nixpkgs.nixlore.dev> <341086.rc1794121545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341086#discussion_r1794142056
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

Actually, is the current assertion correct? I'm trying out this patch locally, and I've set `services.upower.criticalPowerAction = "Suspend"`, so `riskyActionEnabled = true`. I have not yet set `services.upower.allowRiskyCriticalPowerAction` to anything, so it's just the default value of `false`.

Plugging that into this expression, I get:

`!cfg.allowRiskyCriticalPowerAction && riskyActionEnabled` => `!false && true` => `true && true` => `true`

That's wrong, right? Don't we want this configuration to trigger the assertion (i.e., evaluate to `false`)?

I think the `riskyActionEnabled -> cfg.allowRiskyCriticalPowerAction` I suggested above is correct. Or perhaps `!riskyActionEnabled or cfg.allowRiskyCriticalPowerAction`.
