From: "lamarios" <lamarios@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] auto-epp: init at 1.2.1
Date: Tue, 17 Oct 2023 03:09:24 +0000
Message-ID: <261378.rc1361460203@nixpkgs.nixlore.dev>
In-Reply-To: <261378.rc1361021816@nixpkgs.nixlore.dev>
References: <261378@nixpkgs.nixlore.dev> <261378.rc1361021816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261378#discussion_r1361460203
X-GitHub-Login: lamarios
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/auto-epp.nix b/nixos/modules/services/hardware/auto-epp.nix
> @@ -0,0 +1,59 @@
> [...]
> +        description = lib.mdDoc "energy_performance_preference when on battery";
> +      };
> +
> +     acState= mkOption {
> +        type = types.str;
> +        default = "balance_performance";
> +        description = lib.mdDoc "energy_performance_preference when plugged in";
> +      };

I tried this on my machines and it is not working, i tried the following:
```nix
services.auto-epp = {
     enable = true;
     epp_state_for_AC = "performance";
  };
# or
services.auto-epp = {
     enable = true;
     settings.settings.epp_state_for_AC = "performance";
  };
# or
services.auto-epp = {
     enable = true;
     settings.epp_state_for_AC = "performance";
  };
```
I always get that the option does not exist. 

I managed to make it work with:
```nix
    services.auto-epp = {
      enable = mkEnableOption (lib.mdDoc "auto-epp for amd active pstate");
      settings = lib.mkOption {
        type = lib.types.submodule {
          freeformType = format.type;
          options = {
            Settings.epp_state_for_AC = mkOption {

        ....
```

but then I need  to set i t up this way:
```nix
services.auto-epp = {
     enable = true;
     settings.Settings.epp_state_for_AC = "performance";
  };
```

which looks silly
