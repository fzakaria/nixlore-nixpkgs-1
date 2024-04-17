From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hid-fanatecff: init module
Date: Wed, 17 Apr 2024 16:46:50 +0000
Message-ID: <300682.rc1569153994@nixpkgs.nixlore.dev>
In-Reply-To: <300682.patch.6f7734435b07@nixpkgs.nixlore.dev>
References: <300682@nixpkgs.nixlore.dev> <300682.patch.6f7734435b07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300682#discussion_r1569153994
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/hid-fanatecff.nix b/nixos/modules/hardware/hid-fanatecff.nix
> @@ -0,0 +1,34 @@
> [...]
> +with lib;
> +
> +let
> +  cfg = config.hardware.hid-fanatecff;
> +  kernelPackages = config.boot.kernelPackages;
> +in {
> +  options.hardware.hid-fanatecff = {
> +    enable = mkOption {

```suggestion
    enable = lib.mkEnableOption ''
      Fanatec Kernel module.
      Works with the CSL Elite and CSL/ClubSport DD/DD Pro,
      and has experimental support for the ClubSport V2/V2.5,
      Podium DD1/DD2 and CSR Elite.
    '';
```

I recommend you to use mkEnableOption for enable attributes.

https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/development/option-declarations.section.md#mkenableoption-sec-option-declarations-util-mkenableoption
