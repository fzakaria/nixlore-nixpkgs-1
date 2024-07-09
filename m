From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/qgroundcontrol: init module
Date: Tue, 09 Jul 2024 20:16:27 +0000
Message-ID: <325880.rc1671187938@nixpkgs.nixlore.dev>
In-Reply-To: <325880.patch.b480a4b396b5@nixpkgs.nixlore.dev>
References: <325880@nixpkgs.nixlore.dev> <325880.patch.b480a4b396b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325880#discussion_r1671187938
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/qgroundcontrol.nix b/nixos/modules/programs/qgroundcontrol.nix
> @@ -0,0 +1,55 @@
> [...]
> +    # qgroundcontrol requires access to serial ports to communicate with drones
> +    udev.extraRules = lib.optionalString cfg.udevRules.enable ''
> +      # nixos/qgroundcontrol
> +      ${cfg.udevRules.rules}
> +    '';
> +  };
> +
> +  meta.maintainers = pkgs.qgroundcontrol.meta.maintainers ++ (with lib.maintainers; [ pandapip1 ]);

Would you mind pinging the maintainer(s) of the package unless you've already done so? Maintaining a module is quite different from a package, and I don't think I would like it if I were just silently marked as the maintainer of something I wasn't given any notice about.
