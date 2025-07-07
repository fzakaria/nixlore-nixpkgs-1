From: "bodison" <bodison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zapzap: ZapZap 6.0.1.8 still crashes on start
Date: Mon, 07 Jul 2025 17:15:50 +0000
Message-ID: <423107.c3045975642@nixpkgs.nixlore.dev>
In-Reply-To: <423107@nixpkgs.nixlore.dev>
References: <423107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423107#issuecomment-3045975642
X-GitHub-Login: bodison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here it is! Thank you for your immediate response @hatch01 !

```
# https://discourse.nixos.org/t/psa-for-those-with-hibernation-issues-on-nvidia/61834
boot.extraModprobeConfig = ''
  options nvidia_modeset vblank_sem_control=0
'';
# https://wiki.hyprland.org/Nvidia/
boot.kernelParams = [ "nvidia.NVreg_PreserveVideoMemoryAllocations=1" ];
```

```
xserver = {
      enable = true;
      displayManager.gdm = {
        enable = true;
        wayland = true;
      };
      desktopManager.gnome.enable = true;
      xkb = {
        layout = "us";
        variant = "";
      };
      videoDrivers = [ "nvidia" ];
    };
```

```
hardware = {
    graphics = {
      enable = true;
      enable32Bit = true;
    };

    nvidia = {
      modesetting.enable = true;
      powerManagement.enable = true;
      open = false;
      nvidiaSettings = false;
      package = config.boot.kernelPackages.nvidiaPackages.beta;

      #     nix run github:eclairevoyant/pcids
      # PCI:38:0:0
      #         NVIDIA Corporation [10de]
      #         GP106 [GeForce GTX 1060 6GB] [1c03]
    };
  };
```
