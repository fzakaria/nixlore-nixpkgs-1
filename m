From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cosmic-greeter: init; nixos/cosmic: init
Date: Tue, 25 Mar 2025 18:26:31 +0000
Message-ID: <392837.rc2012717420@nixpkgs.nixlore.dev>
In-Reply-To: <392837.rc2012693909@nixpkgs.nixlore.dev>
References: <392837@nixpkgs.nixlore.dev> <392837.rc2012693909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392837#discussion_r2012717420
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
> @@ -0,0 +1,173 @@
> [...]
> +    ]) config.environment.cosmic.excludePackages;
> +
> +    # Required options for the COSMIC DE
> +    environment.sessionVariables.X11_BASE_RULES_XML = "${config.services.xserver.xkb.dir}/rules/base.xml";
> +    environment.sessionVariables.X11_EXTRA_RULES_XML = "${config.services.xserver.xkb.dir}/rules/base.extras.xml";
> +    hardware.graphics.enable = true;
> +    programs.dconf.packages = with pkgs; [ cosmic-session ];
> +    security.pam.services.cosmic-greeter = { };

Can you clarify a bit more on this? What options do you want me to add documentation for? Only `security.pam.services.cosmic-greeter` or any other options too?
