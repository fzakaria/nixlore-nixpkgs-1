From: "30be" <30be@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: lunarvim - Alias neovim is still in node-packages.nix
Date: Sat, 23 Nov 2024 05:02:10 +0000
Message-ID: <358317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358317
X-GitHub-Login: 30be
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. $ sudo nixos-rebuild switch or $ nix-shell -p lunarvim

## Build log

Build Log
```
[lyka@nixos:~]$ sudo nix-shell -p lunarvim
[sudo] password for lyka:
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:34:12:
           33|
           34|   strict = derivationStrict drvAttrs;
             |            ^
           35|

       … while evaluating derivation 'shell'
         whose name attribute is located at /nix/store/71x9lrhwwcp073nd489krbnldcf73s5p-nixos/nixos/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'buildInputs' of derivation 'shell'
         at /nix/store/71x9lrhwwcp073nd489krbnldcf73s5p-nixos/nixos/pkgs/stdenv/generic/make-derivation.nix:383:7:
          382|       depsHostHost                = elemAt (elemAt dependencies 1) 0;
          383|       buildInputs                 = elemAt (elemAt dependencies 1) 1;
             |       ^
          384|       depsTargetTarget            = elemAt (elemAt dependencies 2) 0;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Alias neovim is still in node-packages.nix
```
Detailed Build Log
```
[lyka@nixos:~]$ sudo nix-shell -p lunarvim --show-trace  | wl-copy
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:34:12:
           33|
           34|   strict = derivationStrict drvAttrs;
             |            ^
           35|

       … while evaluating derivation 'shell'
         whose name attribute is located at /nix/store/71x9lrhwwcp073nd489krbnldcf73s5p-nixos/nixos/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'buildInputs' of derivation 'shell'
         at /nix/store/71x9lrhwwcp073nd489krbnldcf73s5p-nixos/nixos/pkgs/stdenv/generic/make-derivation.nix:383:7:
          382|       depsHostHost                = elemAt (elemAt dependencies 1) 0;
          383|       buildInputs                 = elemAt (elemAt dependencies 1) 1;
             |       ^
          384|       depsTargetTarget            = elemAt (elemAt dependencies 2) 0;

       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:44:19:
           43|       value = commonAttrs // {
           44|         outPath = builtins.getAttr outputName strict;
             |                   ^
           45|         drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:34:12:
           33|
           34|   strict = derivationStrict drvAttrs;
             |            ^
           35|

       … while evaluating derivation 'lunarvim-1.4.0'
         whose name attribute is located at /nix/store/71x9lrhwwcp073nd489krbnldcf73s5p-nixos/nixos/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'installPhase' of derivation 'lunarvim-1.4.0'
         at /nix/store/71x9lrhwwcp073nd489krbnldcf73s5p-nixos/nixos/pkgs/by-name/lu/lunarvim/package.nix:101:3:
          100|
          101|   installPhase = ''
             |   ^
          102|     runHook preInstall

       … from call site
         at /nix/store/71x9lrhwwcp073nd489krbnldcf73s5p-nixos/nixos/pkgs/by-name/lu/lunarvim/package.nix:113:50:
          112|
          113|     wrapProgram $out/bin/lvim --prefix PATH : ${ lib.makeBinPath finalAttrs.runtimeDeps } \
             |                                                  ^
          114|       --prefix LD_LIBRARY_PATH : ${lib.getLib stdenv.cc.cc} \

       … while calling 'makeSearchPathOutput'
         at /nix/store/71x9lrhwwcp073nd489krbnldcf73s5p-nixos/nixos/lib/strings.nix:511:5:
          510|     subDir:
          511|     pkgs: makeSearchPath subDir (map (lib.getOutput output) pkgs);
             |     ^
          512|

       … from call site
         at /nix/store/71x9lrhwwcp073nd489krbnldcf73s5p-nixos/nixos/lib/strings.nix:511:11:
          510|     subDir:
          511|     pkgs: makeSearchPath subDir (map (lib.getOutput output) pkgs);
             |           ^
          512|

       … while calling 'makeSearchPath'
         at /nix/store/71x9lrhwwcp073nd489krbnldcf73s5p-nixos/nixos/lib/strings.nix:469:5:
          468|     subDir:
          469|     paths:
             |     ^
          470|     concatStringsSep ":" (map (path: path + "/" + subDir) (filter (x: x != null) paths));

       … while calling the 'concatStringsSep' builtin
         at /nix/store/71x9lrhwwcp073nd489krbnldcf73s5p-nixos/nixos/lib/strings.nix:470:5:
          469|     paths:
          470|     concatStringsSep ":" (map (path: path + "/" + subDir) (filter (x: x != null) paths));
             |     ^
          471|

       … while calling the 'map' builtin
         at /nix/store/71x9lrhwwcp073nd489krbnldcf73s5p-nixos/nixos/lib/strings.nix:470:27:
          469|     paths:
          470|     concatStringsSep ":" (map (path: path + "/" + subDir) (filter (x: x != null) paths));
             |                           ^
          471|

       … while calling the 'filter' builtin
         at /nix/store/71x9lrhwwcp073nd489krbnldcf73s5p-nixos/nixos/lib/strings.nix:470:60:
          469|     paths:
          470|     concatStringsSep ":" (map (path: path + "/" + subDir) (filter (x: x != null) paths));
             |                                                            ^
          471|

       … while calling anonymous lambda
         at /nix/store/71x9lrhwwcp073nd489krbnldcf73s5p-nixos/nixos/lib/strings.nix:470:68:
          469|     paths:
          470|     concatStringsSep ":" (map (path: path + "/" + subDir) (filter (x: x != null) paths));
             |                                                                    ^
          471|

       … from call site
         at /nix/store/71x9lrhwwcp073nd489krbnldcf73s5p-nixos/nixos/lib/strings.nix:470:71:
          469|     paths:
          470|     concatStringsSep ":" (map (path: path + "/" + subDir) (filter (x: x != null) paths));
             |                                                                       ^
          471|

       … while calling 'getOutput'
         at /nix/store/71x9lrhwwcp073nd489krbnldcf73s5p-nixos/nixos/lib/attrsets.nix:1796:23:
         1795|   */
         1796|   getOutput = output: pkg:
             |                       ^
         1797|     if ! pkg ? outputSpecified || ! pkg.outputSpecified

       … while evaluating a branch condition
         at /nix/store/71x9lrhwwcp073nd489krbnldcf73s5p-nixos/nixos/lib/attrsets.nix:1797:5:
         1796|   getOutput = output: pkg:
         1797|     if ! pkg ? outputSpecified || ! pkg.outputSpecified
             |     ^
         1798|       then pkg.${output} or pkg.out or pkg

       … in the left operand of the OR (||) operator
         at /nix/store/71x9lrhwwcp073nd489krbnldcf73s5p-nixos/nixos/lib/attrsets.nix:1797:32:
         1796|   getOutput = output: pkg:
         1797|     if ! pkg ? outputSpecified || ! pkg.outputSpecified
             |                                ^
         1798|       then pkg.${output} or pkg.out or pkg

       … in the argument of the not operator
         at /nix/store/71x9lrhwwcp073nd489krbnldcf73s5p-nixos/nixos/lib/attrsets.nix:1797:10:
         1796|   getOutput = output: pkg:
         1797|     if ! pkg ? outputSpecified || ! pkg.outputSpecified
             |          ^
         1798|       then pkg.${output} or pkg.out or pkg

       … from call site
         at /nix/store/71x9lrhwwcp073nd489krbnldcf73s5p-nixos/nixos/pkgs/by-name/lu/lunarvim/package.nix:58:5:
           57|     nodejs
           58|     nodePackages.neovim
             |     ^
           59|     ripgrep

       … while calling anonymous lambda
         at /nix/store/71x9lrhwwcp073nd489krbnldcf73s5p-nixos/nixos/pkgs/development/node-packages/aliases.nix:31:22:
           30|   mapAliases = aliases:
           31|     lib.mapAttrs (n: alias:
             |                      ^
           32|       removeDistribute

       … from call site
         at /nix/store/71x9lrhwwcp073nd489krbnldcf73s5p-nixos/nixos/pkgs/development/node-packages/aliases.nix:32:7:
           31|     lib.mapAttrs (n: alias:
           32|       removeDistribute
             |       ^
           33|         (removeRecurseForDerivations

       … while calling 'removeDistribute'
         at /nix/store/71x9lrhwwcp073nd489krbnldcf73s5p-nixos/nixos/pkgs/development/node-packages/aliases.nix:19:22:
           18|   # sets from building on Hydra.
           19|   removeDistribute = alias:
             |                      ^
           20|     if lib.isDerivation alias then

       … while evaluating a branch condition
         at /nix/store/71x9lrhwwcp073nd489krbnldcf73s5p-nixos/nixos/pkgs/development/node-packages/aliases.nix:20:5:
           19|   removeDistribute = alias:
           20|     if lib.isDerivation alias then
             |     ^
           21|       lib.dontDistribute alias

       … from call site
         at /nix/store/71x9lrhwwcp073nd489krbnldcf73s5p-nixos/nixos/pkgs/development/node-packages/aliases.nix:20:8:
           19|   removeDistribute = alias:
           20|     if lib.isDerivation alias then
             |        ^
           21|       lib.dontDistribute alias

       … while calling 'isDerivation'
         at /nix/store/71x9lrhwwcp073nd489krbnldcf73s5p-nixos/nixos/lib/attrsets.nix:1282:5:
         1281|   isDerivation =
         1282|     value: value.type or null == "derivation";
             |     ^
         1283|

       … from call site
         at /nix/store/71x9lrhwwcp073nd489krbnldcf73s5p-nixos/nixos/pkgs/development/node-packages/aliases.nix:33:10:
           32|       removeDistribute
           33|         (removeRecurseForDerivations
             |          ^
           34|           (checkInPkgs n alias)))

       … while calling 'removeRecurseForDerivations'
         at /nix/store/71x9lrhwwcp073nd489krbnldcf73s5p-nixos/nixos/pkgs/development/node-packages/aliases.nix:12:33:
           11|   # set to appear while listing all the packages available.
           12|   removeRecurseForDerivations = alias:
             |                                 ^
           13|     if alias.recurseForDerivations or false

       … while evaluating a branch condition
         at /nix/store/71x9lrhwwcp073nd489krbnldcf73s5p-nixos/nixos/pkgs/development/node-packages/aliases.nix:13:5:
           12|   removeRecurseForDerivations = alias:
           13|     if alias.recurseForDerivations or false
             |     ^
           14|     then lib.removeAttrs alias ["recurseForDerivations"]

       … from call site
         at /nix/store/71x9lrhwwcp073nd489krbnldcf73s5p-nixos/nixos/pkgs/development/node-packages/aliases.nix:34:12:
           33|         (removeRecurseForDerivations
           34|           (checkInPkgs n alias)))
             |            ^
           35|       aliases;

       … while calling 'checkInPkgs'
         at /nix/store/71x9lrhwwcp073nd489krbnldcf73s5p-nixos/nixos/pkgs/development/node-packages/aliases.nix:25:20:
           24|   # Make sure that we are not shadowing something from node-packages.nix.
           25|   checkInPkgs = n: alias:
             |                    ^
           26|     if builtins.hasAttr n super

       … while calling the 'throw' builtin
         at /nix/store/71x9lrhwwcp073nd489krbnldcf73s5p-nixos/nixos/pkgs/development/node-packages/aliases.nix:27:10:
           26|     if builtins.hasAttr n super
           27|     then throw "Alias ${n} is still in node-packages.nix"
             |          ^
           28|     else alias;

       error: Alias neovim is still in node-packages.nix
```
## Additional context

configuration.nix
```

{ config, pkgs, ... }:

{
    imports =
    [
        ./hardware-configuration.nix
    ];
    nix = {
        settings.experimental-features = ["nix-command" "flakes"];
        gc.automatic = true;
        gc.dates = "03:15";
    };
# Bootloader.
    boot =
    {
        loader = {
            systemd-boot.enable = true;
            efi.canTouchEfiVariables = true;
            };
        extraModulePackages = with config.boot.kernelPackages; [v4l2loopback ];
        kernelModules = [ "v4l2loopback" "snd-aloop"];
    };
    networking.hostName = "nixos"; # Define your hostname.
        networking.networkmanager.enable = true;
    time.timeZone = "Europe/Moscow";
    i18n.defaultLocale = "en_US.UTF-8";

    i18n.extraLocaleSettings = {
        LC_ADDRESS = "ru_RU.UTF-8";
        LC_IDENTIFICATION = "ru_RU.UTF-8";
        LC_MEASUREMENT = "ru_RU.UTF-8";
        LC_MONETARY = "ru_RU.UTF-8";
        LC_NAME = "ru_RU.UTF-8";
        LC_NUMERIC = "ru_RU.UTF-8";
        LC_PAPER = "ru_RU.UTF-8";
        LC_TELEPHONE = "ru_RU.UTF-8";
        LC_TIME = "ru_RU.UTF-8";
    };

# Define a user account. Don't forget to set a password with ‘passwd’.
    users.users.lyka = {
        isNormalUser = true;
        description = "lyka";
        extraGroups = [ "networkmanager" "wheel" ];
    };

# Allow unfree packages
    nixpkgs.config.allowUnfree = true;

# List packages installed in system profile. To search, run:
# $ nix search wget
    environment.systemPackages = with pkgs; [
        grim slurp# screenshot functionality
        cliphist wl-clipboard dmenu # Cliphist
        sway
        telegram-desktop
        obsidian
        alacritty
        firefox
        git gh
        autotiling autotiling-rs # Not sure which one is better
        synapse
        qbittorrent
        nnn
        cmake
        anki
        pwvucontrol
        waybar
        scrcpy
        steam-run
        ripgrep
        libreoffice
        p7zip unzip
        android-studio
        stylua
        lua-language-server
        wget
        vscode
        libgcc
        lldb
        gdb
        silicon
        mumble
        gh
        zoom-us
        droidcam
        okular
        xp-pen-deco-01-v2-driver
        lunarvim
        gimp
        undollar
        vlc
        sshfs
    ];
    environment.variables = { VISUAL = "lvim"; };
    services = {
        gnome.gnome-keyring.enable = true;
        openssh.enable = true;
        getty.autologinUser = "lyka";
        pipewire = {
            enable = true;
            alsa.enable = true;
            alsa.support32Bit = true;
            pulse.enable = true;
            jack.enable = true;
        };
# Configure keymap in X11
        xserver.xkb = {
            layout = "ru";
            variant = "";
        };
        flatpak.enable = true;
        x2goserver.enable = true;
        printing = {
            enable = true;
            drivers = with pkgs; [ samsung-unified-linux-driver gutenprint ];
        };
    };
    programs = {
        sway = {
            enable = true;
            wrapperFeatures.gtk = true; # Not sure why is this needed.
        };
        thunar.enable = true;
        adb.enable = true;
        hyprland.enable = true;
        nix-ld = {
            enable = true;
            libraries = [];
        };
    };
    hardware.pulseaudio.package = pkgs.pulseaudioFull;
    hardware.pulseaudio.enable = false;
    hardware.graphics.enable = true; # Not sure - why

    fonts.packages = with pkgs; [
        (nerdfonts.override { fonts = [ "JetBrainsMono" ]; })
            takao
    ];

    security.rtkit.enable = true;
    virtualisation.podman.enable = true;
    virtualisation.virtualbox.host.enable = true;
    networking.firewall.allowedTCPPorts = [ 8080 8888 ];
    users.extraGroups.vboxusers.members = [ "lyka" ];

    system.autoUpgrade.enable = true;
    system.stateVersion = "24.05"; # DO NOT CHANGE
}

```
## Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.61, NixOS, 25.05 (Warbler), 25.05beta710087.23e89b7da85c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"home-manager, nixos, nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

## Notify maintainers
@prominentretail @lebensterben

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/358317
