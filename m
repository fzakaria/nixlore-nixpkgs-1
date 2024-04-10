From: "gallexme" <gallexme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/sddm: allow running on wayland without xserver enabled
Date: Wed, 10 Apr 2024 12:17:01 +0000
Message-ID: <291913.c2047392306@nixpkgs.nixlore.dev>
In-Reply-To: <291913@nixpkgs.nixlore.dev>
References: <291913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291913#issuecomment-2047392306
X-GitHub-Login: gallexme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

breaks for me
i only use
```nix
              xserver = {
                # Enable the X11 windowing system.
                enable = true;
                # Enable the GNOME Desktop Environment.
                # services.xserver.displayManager.lightdm = {enable = true;
                # greeter.enable = false;

                # };

                displayManager = {
                  gdm = {
                    enable = true;
                    autoSuspend = false;
                  };
                };
                desktopManager.gnome.enable = true;

                # services.xserver.displayManager.autoLogin.user = "moot";
                # Configure keymap in X11

                layout = "us";
                xkbVariant = "";
              };

  services = {
    xserver = {
      # boot.initrd.kernelModules = ["amdgpu"];
      videoDrivers = ["amdgpu"];
      # videoDrivers = [
      #   "modesetting"
      # ];
      xrandrHeads = [
        "DP-2"
        {
          output = "DP-1";
          primary = true;
        }
      ];
      exportConfiguration = true;
    };
  };
```
+ hyprland
```
 sudo nixos-rebuild boot --flake .    --show-trace   --max-jobs 2 --keep-going --cores 20  --option eval-cache false
warning: Git tree '/home/moot/dev/depot_space' is dirty
warning: input 'flake-utils' has an override for a non-existent input 'nixpkgs'
warning: input 'mk-shell-bin' has an override for a non-existent input 'nixpkgs'
error:
       … while calling the 'seq' builtin

         at /nix/store/skrr54jsvr8qdsfd1jghmylvbqkcajlp-source/lib/modules.nix:322:18:

          321|         options = checked options;
          322|         config = checked (removeAttrs config [ "_module" ]);
             |                  ^
          323|         _module = checked (config._module);

       … while calling the 'throw' builtin

         at /nix/store/skrr54jsvr8qdsfd1jghmylvbqkcajlp-source/lib/modules.nix:298:18:

          297|                     ''
          298|             else throw baseMsg
             |                  ^
          299|         else null;

       error: The option `services.xserver.displayManager.sessionPackages' does not exist. Definition values:
       - In `/nix/store/skrr54jsvr8qdsfd1jghmylvbqkcajlp-source/flake.nix':
           {
             _type = "if";
             condition = false;
             content = [
               <derivation qtile-wayland-session>
           ...
```
          repl is also broken any advice?
