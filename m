From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Garbled video output after an update
Date: Tue, 20 Aug 2024 22:52:59 +0000
Message-ID: <334616.c2299894287@nixpkgs.nixlore.dev>
In-Reply-To: <334616@nixpkgs.nixlore.dev>
References: <334616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334616#issuecomment-2299894287
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You appear to be using home-manager; which revision of Nixpkgs is your wayland compositor built from?

SDDM and Plasma are installed system-wide. This is a screenshot of SDDM.

> What drivers are you using?

Here's the output of glxinfo on the working version: https://gist.github.com/suhr/9c6a9b4ea57d26a2b2a5ed5134267b1f

> Ideally post your config.

Here are the relevant parts:

```
  services.xserver.enable = true;
  services.xserver.videoDrivers = [ "intel" "radeon" ];
  services.xserver.dpi = 192;
  hardware.graphics = {
    enable = true;
    extraPackages = with pkgs; [
      vaapiIntel
      vaapiVdpau
      libvdpau-va-gl
      intel-media-driver
    ];
  };

  services.xserver.displayManager.sessionCommands = ''
    export MOZ_ENABLE_WAYLAND=1
  '';
  services.displayManager.sddm.enable = true;
  services.xserver.desktopManager.plasma5.enable = true;
```
