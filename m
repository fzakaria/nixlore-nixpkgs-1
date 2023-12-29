From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vesktop: Unable to screenshare on Wayland
Date: Fri, 29 Dec 2023 00:24:25 +0000
Message-ID: <277230.c1871642315@nixpkgs.nixlore.dev>
In-Reply-To: <277230@nixpkgs.nixlore.dev>
References: <277230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277230#issuecomment-1871642315
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'm not able to reproduce this when running vesktop from e1fa12d4f6c6fe19ccb59cac54b5b3f25e160870 on nixpkgs-unstable; screen sharing and venmic's audio sharing work as expected. it seems to be an internal webrtc error judging by the file path `shared_screencast_stream.cc`, which can be found [here](https://webrtc.googlesource.com/src/+/refs/heads/main/modules/desktop_capture/linux/wayland/shared_screencast_stream.cc).

i'm thinking this might be an `xdg-desktop-portal-hyprland` issue, as i'm using `xdg-desktop-portal-gnome` and unaware of any issues with other portals. after looking at the upstream tracker, [there](https://github.com/hyprwm/xdg-desktop-portal-hyprland/issues/97) [are](https://github.com/hyprwm/xdg-desktop-portal-hyprland/issues/102) [a](https://github.com/hyprwm/xdg-desktop-portal-hyprland/issues/126) [good](https://github.com/hyprwm/xdg-desktop-portal-hyprland/issues/131) [number](https://github.com/hyprwm/xdg-desktop-portal-hyprland/issues/132) [of](https://github.com/hyprwm/xdg-desktop-portal-hyprland/issues/136) [issues](https://github.com/hyprwm/xdg-desktop-portal-hyprland/issues/137) relating to failed screenshares, so you might have better luck using a different portal implementation
