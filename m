From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] nixos/nufetch: init module
Date: Wed, 28 May 2025 20:18:08 +0000
Message-ID: <411780.rc2112675988@nixpkgs.nixlore.dev>
In-Reply-To: <411780.patch.2ea89357ff1c@nixpkgs.nixlore.dev>
References: <411780@nixpkgs.nixlore.dev> <411780.patch.2ea89357ff1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411780#discussion_r2112675988
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nufetch/nufetch.nix b/nixos/modules/programs/nufetch/nufetch.nix
> @@ -0,0 +1,180 @@
> [...]
> +    enable = mkEnableOption "Enable Neofetch with custom options, a command-line utility to display system information.";
> +    package = mkOption {
> +      type = types.package;
> +      default = pkgs.nufetch-for-nixos-module;
> +      defaultText = "pkgs.nufetch-for-nixos-module";
> +      description = "Set version of nufetch package to use.";
> +    };
> +    os = mkOption {

This should *probably* be under a `settings` option according to RFC 42...?
