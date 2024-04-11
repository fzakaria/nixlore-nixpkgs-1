From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Lomiri shell package, modules & tests: init
Date: Thu, 11 Apr 2024 15:43:47 +0000
Message-ID: <292872.rc1561246316@nixpkgs.nixlore.dev>
In-Reply-To: <292872.patch.399d6988547f@nixpkgs.nixlore.dev>
References: <292872@nixpkgs.nixlore.dev> <292872.patch.399d6988547f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292872#discussion_r1561246316
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/lightdm-greeters/lomiri.nix b/nixos/modules/services/x11/display-managers/lightdm-greeters/lomiri.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  options = {
> +    services.xserver.displayManager.lightdm.greeters.lomiri = {
> +      enable = lib.mkEnableOption (lib.mdDoc "lomiri's greeter as the lightdm greeter");
> +    };
> +  };
> +
> +  config = lib.mkIf (ldmcfg.enable && cfg.enable) {

Note to self: I think this module is highly likely to be missing some stuff in case `services.xserver.displayManager.lightdm.greeters.lomiri.enable && (!services.desktopManager.lomiri.enable)`, basically requiring some code duplication (since the shell is also the greeter).

IMO that's *prolly* not worth blocking this on? I'm fine with a DE-specific DM being abit broken when not using said DE, will just put it on my TODO list.
