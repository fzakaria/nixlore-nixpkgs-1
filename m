From: "domodoiddd" <domodoiddd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hyprland: Second monitor doesn't work
Date: Tue, 16 Jul 2024 23:08:09 +0000
Message-ID: <303153.c2231961615@nixpkgs.nixlore.dev>
In-Reply-To: <303153@nixpkgs.nixlore.dev>
References: <303153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303153#issuecomment-2231961615
X-GitHub-Login: domodoiddd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Sorry for this terrible paste)
This code is for all desktop machines:

`
  programs.xwayland.enable = true; # wether to enable xwayland for system
  i18n.inputMethod = {
    enabled = "fcitx5";
    fcitx5.addons = with pkgs; [
      fcitx5-mozc
      #fcitx5
      fcitx5-chewing
      fcitx5-configtool
      fcitx5-hangul
      fcitx5-m17n
      fcitx5-mozc
      fcitx5-gtk
    ];
  };

  # Enable the X11 windowing system.
  services.xserver.enable = true;

  # Configure keymap in X11
  services.xserver.xkb.layout = "us"; # was renamed services.xserver.layout = "us";

  # --- Display manager ---
  #services.xserver.displayManager.lightdm.enable = true;
  services.displayManager.sddm.enable = true;
  
  programs.hyprland.enable = true; # Enable hyprland window manager
  services= {
    #Enable touchpad
    libinput = {
      enable = true;
      touchpad.middleEmulation = true;
      touchpad.tapping = true;
      touchpad.naturalScrolling = true;
      touchpad.scrollMethod = "twofinger";
      touchpad.disableWhileTyping = true;
      touchpad.accelSpeed = "0.3";
      #touchpad.clickMethod = "clickfinger";
    };
  };

  # Make qt application look the same as gtk applications
  qt.enable = true;
  qt.platformTheme = "gtk2";
  qt.style = "gtk2";

  # Enable OpenGL
  hardware.opengl = {
    enable = true;
    driSupport = true;
    driSupport32Bit = true;
  };

  #hardware.opengl.extraPackages = [ pkgs.mesa.drivers ];
  hardware.opengl.extraPackages = [
    pkgs.mesa.drivers
    pkgs."intel-media-driver"
    pkgs."intel-compute-runtime"
    pkgs.rocmPackages.clr.icd
    pkgs.amdvlk
    #intel-vaapi-driver #for older i965 drivers
  ];
  
  # Enable light
  programs.light.enable = true;

`

This code is for my current laptop, yes, sure, I must mention that on this laptop I have two graphic cards: intel + nvidia, this is my specialisation with intel-only enabled graphic card, I think that this must work for sure, but it doesn't work with the second monitor if I don't connect my laptop to second monitor on system boot:

`
  specialisation = {
    # Just configuration for usage of only intel videocard
    intel-only.configuration = {
      system.nixos.tags = [ "intel-only" ];
      boot.kernelParams = [
        "acpi_rev_override"
        "mem_sleep_default=deep"
        "intel_iommu=igfx_off"
        "intel_iommu=on"
        "iommu=pt"
        "splash"
        "fbcon=font:TER16x32"
        "pcie_aspm=force"
      ];
      services.xserver.videoDrivers = [ "intel" ];
      boot.extraModprobeConfig = ''
        blacklist nouveau
        options nouveau modeset=0
      '';

      services.udev.extraRules = ''
        # Remove NVIDIA USB xHCI Host Controller devices, if present
        ACTION=="add", SUBSYSTEM=="pci", ATTR{vendor}=="0x10de", ATTR{class}=="0x0c0330", ATTR{power/control}="auto", ATTR{remove}="1"
        # Remove NVIDIA USB Type-C UCSI devices, if present
        ACTION=="add", SUBSYSTEM=="pci", ATTR{vendor}=="0x10de", ATTR{class}=="0x0c8000", ATTR{power/control}="auto", ATTR{remove}="1"
        # Remove NVIDIA Audio devices, if present
        ACTION=="add", SUBSYSTEM=="pci", ATTR{vendor}=="0x10de", ATTR{class}=="0x040300", ATTR{power/control}="auto", ATTR{remove}="1"
        # Remove NVIDIA VGA/3D controller devices
        ACTION=="add", SUBSYSTEM=="pci", ATTR{vendor}=="0x10de", ATTR{class}=="0x03[0-9]*", ATTR{power/control}="auto", ATTR{remove}="1"
      '';
      boot.blacklistedKernelModules =
        [ "nouveau" "nvidia" "nvidia_drm" "nvidia_modeset" ];

    };
    # there are other 5 specialisations but I won't show them here
`

Also for all specialisations on these latptop I have these(Now I feel that this can cause an issue):
`
  services.xserver.dpi = 160;
  environment.variables = {
    #GDK_SCALE = "2";
    GDK_DPI_SCALE = "1";
    _JAVA_OPTIONS = "-Dsun.java2d.uiScale=2";
    #WLR_DRM_DEVICES = "/dev/dri/card1 sway";
  };
`

And these things too(But I think it can't cause an issue):

`
  powerManagement.cpuFreqGovernor = lib.mkDefault "powersave";
  boot.kernelModules =
    [ "kvm-intel" "vfio" "vfio_iommu_type1" "vfio_pci" "vfio_virqfd" ];
  boot.extraModulePackages = [ ];

`
