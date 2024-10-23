From: "anthr76" <anthr76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: cannot no longer set `privateTmp = false;`
Date: Wed, 23 Oct 2024 21:48:22 +0000
Message-ID: <350598.c2433527246@nixpkgs.nixlore.dev>
In-Reply-To: <350598@nixpkgs.nixlore.dev>
References: <350598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350598#issuecomment-2433527246
X-GitHub-Login: anthr76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `extraLibraries` is broken:

```
error:
       … while calling the 'head' builtin
         at /nix/store/dyzl40h25l04565n90psbhzgnc5vp2xr-source/lib/attrsets.nix:1575:11:
         1574|         || pred here (elemAt values 1) (head values) then
         1575|           head values
             |           ^
         1576|         else

       … while evaluating the attribute 'value'
         at /nix/store/dyzl40h25l04565n90psbhzgnc5vp2xr-source/lib/modules.nix:816:9:
          815|     in warnDeprecation opt //
          816|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          817|         inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/dyzl40h25l04565n90psbhzgnc5vp2xr-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `system.systemBuilderArgs':

       … while evaluating definitions from `/nix/store/dyzl40h25l04565n90psbhzgnc5vp2xr-source/nixos/modules/system/activation/activatable-system.nix':

       … while evaluating the option `system.activationScripts.etc.text':

       … while evaluating definitions from `/nix/store/dyzl40h25l04565n90psbhzgnc5vp2xr-source/nixos/modules/system/etc/etc-activation.nix':

       … while evaluating definitions from `/nix/store/dyzl40h25l04565n90psbhzgnc5vp2xr-source/nixos/modules/system/etc/etc.nix':

       … while evaluating the option `environment.etc.dbus-1.source':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attempt to call something which is not a function but a list: [ «thunk» ]
       at /nix/store/dyzl40h25l04565n90psbhzgnc5vp2xr-source/nixos/modules/programs/steam.nix:52:52:
           51|         extraLibraries = pkgs: let
           52|           prevLibs = if prev ? extraLibraries then prev.extraLibraries pkgs else [ ];
             |                                                    ^
           53|           additionalLibs = with config.hardware.graphics;
```

```Nix
  programs.steam = {
    enable = true;
    gamescopeSession.enable = true;
    extest.enable = false;
    protontricks.enable = true;
    fontPackages = with pkgs; [
      liberation_ttf
      wqy_zenhei
      source-han-sans
    ];
    extraPackages = with pkgs; [
      gamemode
    ];
    package = pkgs.steam.override {
      extraEnv = { STEAM_FORCE_DESKTOPUI_SCALING = "1.5"; };
      extraLibraries = [ pkgs.libxcb ];
    };
    extraCompatPackages = with pkgs; [ proton-ge-bin ];
  };
```

I did add it to `extraPackages` and that worked!!! 🎉
