From: "evilbulgarian" <evilbulgarian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kodi wayland / cage setup unstable
Date: Wed, 17 Jan 2024 04:20:26 +0000
Message-ID: <276855.c1894913487@nixpkgs.nixlore.dev>
In-Reply-To: <276855@nixpkgs.nixlore.dev>
References: <276855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276855#issuecomment-1894913487
X-GitHub-Login: evilbulgarian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got it to work by using xorg instead and getting the addons in this format:
```nix  services.xserver.enable = true;
  services.xserver.desktopManager.kodi.enable = true;
  services.xserver.displayManager.autoLogin.enable = true;
  services.xserver.displayManager.autoLogin.user = "kodi";

  # This may be needed to force Lightdm into 'autologin' mode.
  # Setting an integer for the amount of time lightdm will wait
  # between attempts to try to autologin again. 
  services.xserver.displayManager.lightdm.autoLogin.timeout = 3;

  services.xserver.desktopManager.kodi.package = pkgs.kodi.withPackages (pkgs: with pkgs; [ inputstreamhelper inputstream-adaptive inputstream-ffmpegdirect inputstream-rtmp vfs-libarchive vfs-rar ]);
```
