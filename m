From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] upower: Upgrade to 1.90.6 and extend CriticalPowerActions
Date: Wed, 09 Oct 2024 19:33:42 +0000
Message-ID: <341086.rc1794126552@nixpkgs.nixlore.dev>
In-Reply-To: <341086.patch.e81102472a7e@nixpkgs.nixlore.dev>
References: <341086@nixpkgs.nixlore.dev> <341086.patch.e81102472a7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341086#discussion_r1794126552
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/upower.nix b/nixos/modules/services/hardware/upower.nix
> @@ -179,24 +179,59 @@ in
> [...]
>          default = "HybridSleep";
>          description = ''
>            The action to take when `timeAction` or
>            `percentageAction` has been reached for the batteries
> -          (UPS or laptop batteries) supplying the computer
> +          (UPS or laptop batteries) supplying the computer.
> +
> +          When set to `Suspend` or `Ignore`, `allowRiskyCriticalPowerAction`

I recently learned there's special syntax for referencing options. See https://github.com/NixOS/nixpkgs/tree/master/doc#roles

```suggestion
          When set to `Suspend` or `Ignore`, {option}`services.upower.allowRiskyCriticalPowerAction`
```
