From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/sddm: allow running on wayland without xserver enabled
Date: Sun, 03 Mar 2024 12:21:21 +0000
Message-ID: <291913.rc1510253322@nixpkgs.nixlore.dev>
In-Reply-To: <291913.rc1510229305@nixpkgs.nixlore.dev>
References: <291913@nixpkgs.nixlore.dev> <291913.rc1510229305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291913#discussion_r1510253322
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/default.nix b/nixos/modules/services/display-managers/default.nix
> @@ -0,0 +1,129 @@
> [...]
> +        message = ''
> +          services.displayManager.autoLogin.enable requires services.displayManager.autoLogin.user to be set
> +        '';
> +      }
> +    ];
> +
> +    # so that the service won't be enabled when only startx is used
> +    systemd.services.display-manager.enable =

Bigger refactors are out of scope of this PR. We can do this later.
