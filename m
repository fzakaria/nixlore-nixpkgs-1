From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cosmic-greeter: init; nixos/cosmic: init
Date: Tue, 25 Mar 2025 18:09:57 +0000
Message-ID: <392837.rc2012677668@nixpkgs.nixlore.dev>
In-Reply-To: <392837.patch.14d55c19b584@nixpkgs.nixlore.dev>
References: <392837@nixpkgs.nixlore.dev> <392837.patch.14d55c19b584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392837#discussion_r2012677668
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
> @@ -0,0 +1,173 @@
> [...]
> +    environment.sessionVariables.X11_EXTRA_RULES_XML = "${config.services.xserver.xkb.dir}/rules/base.extras.xml";
> +    hardware.graphics.enable = true;
> +    programs.dconf.packages = with pkgs; [ cosmic-session ];
> +    security.pam.services.cosmic-greeter = { };
> +    security.polkit.enable = true;
> +    security.rtkit.enable = true;
> +    services.accounts-daemon.enable = true;
> +    services.displayManager.sessionPackages = with pkgs; [ cosmic-session ];

```suggestion
    services.displayManager.sessionPackages = [ pkgs.cosmic-session ];
```
