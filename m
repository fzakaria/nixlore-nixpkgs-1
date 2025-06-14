From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cosmic: geoclue2 fixes
Date: Sat, 14 Jun 2025 06:39:23 +0000
Message-ID: <415901.rc2146556577@nixpkgs.nixlore.dev>
In-Reply-To: <415901.rc2146549542@nixpkgs.nixlore.dev>
References: <415901@nixpkgs.nixlore.dev> <415901.rc2146549542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415901#discussion_r2146556577
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
> @@ -141,6 +141,7 @@ in
>      services.accounts-daemon.enable = true;
>      services.displayManager.sessionPackages = [ pkgs.cosmic-session ];
>      services.geoclue2.enable = true;
> +    services.geoclue2.agentWhitelist = [ "geoclue-demo-agent" ];
>      services.geoclue2.enableDemoAgent = false;

COSMIC has a demo agent that conflicts with the geoclue2 demo agent. But in order for it to run, the agent must be whitelisted. That's what the refactor is in the geoclue2 module. :)
