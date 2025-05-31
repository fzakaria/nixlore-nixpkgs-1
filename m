From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cosmic: Better geoclue2 workaround
Date: Sat, 31 May 2025 02:30:54 +0000
Message-ID: <412507.rc2117073930@nixpkgs.nixlore.dev>
In-Reply-To: <412507.rc2117063795@nixpkgs.nixlore.dev>
References: <412507@nixpkgs.nixlore.dev> <412507.rc2117063795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412507#discussion_r2117073930
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
> @@ -114,13 +114,15 @@ in
> [...]
>      services.libinput.enable = true;
>      services.upower.enable = true;
>      # Required for screen locker
>      security.pam.services.cosmic-greeter = { };
>  
> +    # Fix for https://github.com/pop-os/cosmic-settings/issues/1154
> +    services.geoclue2.enable = true;
> +    services.geoclue2.enableDemoAgent = lib.mkDefault false; # No need to enable the demo agent to fix the bug; only the geoclue2 service needs to run

Didn't realize that COSMIC did in fact have an agent. I'll revert that.
