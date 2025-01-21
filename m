From: "asosnovsky" <asosnovsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot use screen capture with wayland KDE
Date: Tue, 21 Jan 2025 01:39:01 +0000
Message-ID: <375421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375421
X-GitHub-Login: asosnovsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Still an issue for now on nixos 24.11
> 
> This is an error I get when I try to use screen capture with obs/slack/chrome
> 
> obs
> ```
> Jan 20 20:33:33 fwbook obs[216583]: warning: [pipewire] Failed to create session, denied or cancelled by user
> Jan 20 20:33:33 fwbook kded6[213834]: Registering ":1.389/StatusNotifierItem" to system tray
> Jan 20 20:33:33 fwbook kded6[213834]: Service  ":1.389" unregistered
> Jan 20 20:33:33 fwbook wpa_supplicant[2558]: wlp1s0: CTRL-EVENT-SIGNAL-CHANGE above=1 signal=-35 noise=9999 txrate=960700
> Jan 20 20:33:34 fwbook obs[216583]: info: PipeWire initialized
> Jan 20 20:33:34 fwbook xdg-desktop-portal-kde[213959]: xdp-kde-screencast: zkde_screencast_unstable_v1 does not seem to be available
> Jan 20 20:33:34 fwbook obs[216583]: warning: [pipewire] Failed to create session, denied or cancelled by user
> Jan 20 20:33:34 fwbook kded6[213834]: Registering ":1.390/StatusNotifierItem" to system tray
> Jan 20 20:33:34 fwbook kded6[213834]: Service  ":1.390" unregistered
> ```
> 
> chrome
> ```
> 00
> Jan 20 20:36:32 fwbook xdg-desktop-portal-kde[213959]: xdp-kde-screencast: zkde_screencast_unstable_v1 does not seem to be available
> Jan 20 20:36:32 fwbook chromium[217126]: [217126:217126:0120/203632.511477:ERROR:screen_capture_portal_interface.cc(78)] Failed to request the session subscription.
> Jan 20 20:36:32 fwbook chromium[217126]: [217126:217126:0120/203632.511494:ERROR:base_capturer_pipewire.cc(81)] ScreenCastPortal failed: 3
> Jan 20 20:36:32 fwbook kded6[213834]: Registering ":1.403/StatusNotifierItem" to system tray
> Jan 20 20:36:32 fwbook kded6[213834]: Service  ":1.403" unregistered
> Jan 20 20:36:33 fwbook wpa_supplicant[2558]: wlp1s0: CTRL-EVENT-SIGNAL-CHANGE above=1 signal=-35 noise=9999 txrate=960700
> Jan 20 20:36:34 fwbook xdg-desktop-portal-kde[213959]: xdp-kde-screencast: zkde_screencast_unstable_v1 does not seem to be available
> Jan 20 20:36:34 fwbook chromium[217126]: [217126:217126:0120/203634.404820:ERROR:screen_capture_portal_interface.cc(78)] Failed to request the session subscription.
> Jan 20 20:36:34 fwbook chromium[217126]: [217126:217126:0120/203634.404842:ERROR:base_capturer_pipewire.cc(81)] ScreenCastPortal failed: 3
> Jan 20 20:36:34 fwbook kded6[213834]: Registering ":1.404/StatusNotifie
> ```
> 
> 
> ```nix
> services.displayManager.sddm.enable = true;
>   services.displayManager.sddm.wayland.enable = true;
> services.desktopManager.plasma6.enable = true;
>     xdg.portal.extraPortals = [
>       pkgs.xdg-desktop-portal-kde
>       pkgs.kdePackages.kwallet
>     ];
>     environment.systemPackages = with pkgs; [
>       kdePackages.plasma-browser-integration
>       kdePackages.xdg-desktop-portal-kde
>       konsave # save configs
>       kdePackages.kwayland
>         wayland
>         wayland-protocols
>         wayland-utils
>         xdg-desktop-portal-wlr
>         xdg-desktop-portal-gtk
>     ];
>  environment.sessionVariables.NIXOS_OZONE_WL = "1";
>       programs.xwayland.enable = true;
>       xdg.portal = {
>         enable = true;
>         xdgOpenUsePortal = true;
>         extraPortals = with pkgs;[
>           xdg-desktop-portal-gtk
>           xdg-desktop-portal-wlr
>           xdg-desktop-portal
>         ];
>       };
> ```
> 
>  

 _Originally posted by @asosnovsky in [#127849](https://github.com/NixOS/nixpkgs/issues/127849#issuecomment-2603455939)_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/375421
