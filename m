From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/logiops: init
Date: Tue, 20 Feb 2024 18:01:52 +0000
Message-ID: <287399.rc1496267781@nixpkgs.nixlore.dev>
In-Reply-To: <287399.patch.14d265d20e3d@nixpkgs.nixlore.dev>
References: <287399@nixpkgs.nixlore.dev> <287399.patch.14d265d20e3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287399#discussion_r1496267781
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/logiops.nix b/nixos/modules/services/hardware/logiops.nix
> @@ -0,0 +1,144 @@
> [...]
> +  inherit (lib) mkEnableOption mkIf mkOption types;
> +  cfg = config.services.logiops;
> +  format = pkgs.formats.libconfig { };
> +in {
> +  options.services.logiops = {
> +    enable = mkEnableOption
> +      "logiops, an unofficial userspace driver for HID++ Logitech devices";
> +

I forgot to mention this: can you please add a `package = mkPackageOption …` here and use it instead of `pkgs.logiops`? Thanks.
