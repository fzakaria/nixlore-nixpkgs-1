From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Torzu: udev rules have no effect on Joycons
Date: Sun, 26 Jan 2025 06:14:44 +0000
Message-ID: <374238.c2614230795@nixpkgs.nixlore.dev>
In-Reply-To: <374238@nixpkgs.nixlore.dev>
References: <374238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374238#issuecomment-2614230795
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have confirmed this behaviour is an issue with the `72-yuzu-input.rules` file itself by way of the following:

1. Installed Ubuntu on a laptop
2. `sudo cp 72-yuzu-input.rules /lib/udev/rules.d/; sudo reboot`
3. Connect Joycons via bluetooth
4. Downloaded and installed jetify devbox on Ubuntu
``` sh
curl -fsSL https://get.jetify.com/devbox | bash # get devbox
mkdir ~/torzu # create a devbox shell folder where we'll get Nix Torzu
cd ~/torzu
devbox init
devbox add torzu # Add Nix Torzu package
devbox shell
which yuzu # confirm our yuzu is coming from our devbox profile directory
yuzu
# Emulation -> Configure -> Controls: no joycons are detected
```
4. Downloaded latest x86_64v3 appimage build from https://github.com/pkgforge-dev/Torzu-AppImage/releases
```sh
curl -LO https://github.com/pkgforge-dev/Torzu-AppImage/releases/download/r27198.02cfee3f1/Torzu-r27198.02cfee3f1-anylinux-x86_64_v3.AppImage
chmod +x ./Torzu-r27198.02cfee3f1-anylinux-x86_64_v3.AppImage
# Disable Bubble Wrap which will prevent the appImage from running
sudo sysctl -w kernel.apparmor_restrict_unprivileged_unconfined=0
sudo sysctl -w kernel.apparmor_restrict_unprivileged_userns=0
./Torzu-r27198.02cfee3f1-anylinux-x86_64_v3.AppImage
# Emulation -> Configure -> Controls:  no joycons are detected
# quit
sudo ./Torzu-r27198.02cfee3f1-anylinux-x86_64_v3.AppImage
# Emulation -> Configure -> Controls:  joycons ARE detected when launched via sudo
```

I'll have to see if I can find a solution for this upstream, will leave this open and report back when I find it so we can implement it in NixOS.
