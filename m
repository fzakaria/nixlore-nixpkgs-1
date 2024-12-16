From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/espanso: fix wayland problems due to missing capabilities
Date: Mon, 16 Dec 2024 19:44:30 +0000
Message-ID: <328890.rc1887472577@nixpkgs.nixlore.dev>
In-Reply-To: <328890.rc1885914522@nixpkgs.nixlore.dev>
References: <328890@nixpkgs.nixlore.dev> <328890.rc1885914522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328890#discussion_r1887472577
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/espanso-capdacoverride/default.nix b/nixos/modules/programs/espanso-capdacoverride/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +        (final: prev: {
> +          _espanso-wayland-orig = prev.espanso-wayland;
> +          espanso-wayland = pkgs.callPackage ./espanso-capdacoverride.nix {
> +            capDacOverrideWrapperDir = "${config.security.wrapperDir}";
> +            espanso = cfg.package;
> +          };
> +        })
> +      ];

The idea was that by enabling the module via `programs.espanso.capdacoverride.enable = true`, the overlay automatically ensures that anything referencing `pkgs.espanso-wayland` (e.g., your NixOS and/or Home-Manager configuration) installs the correct (wrapped) package. Not sure whether this is the best interface, I'm open for suggestions.

The reason this is done via an overlay instead of defining `pkgs.espanso-wayland` directly with the wrapper library build-in is that the build depends on the NixOS configuration variable `security.wrapperDir`, which is only known at configuration time. I recently realized that this variable is actually an **internal** variable and that many packages seem to hardcode its default value `"/run/wrappers/bin"` instead of using `security.wrapperDir`. If we would do the same, we could definitely avoid the overlay. Not sure whether this is a good idea, though.
