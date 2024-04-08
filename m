From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fix GTK4 apps relying on gtk-update-icon-cache
Date: Mon, 08 Apr 2024 15:37:27 +0000
Message-ID: <302605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302605
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/301865 made it so that the GTK 3 dependency is not needed in Nixpkgs but it should really be fixed upstream so that we can clean up the expressions and other parties can also benefit. [Example of upstream MR](https://gitlab.gnome.org/GNOME/swell-foop/-/merge_requests/34)

The following apps are affected

- [ ] [`hydrapaper`](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name/hy/hydrapaper/package.nix) cc @lachrymaLF
- [ ] [`passes`](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name/pa/passes/package.nix) cc @fgaz
- [ ] [`glide-media-player`](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name/gl/glide-media-player/package.nix) cc @Aleksanaa
- [ ] [`smile`](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name/sm/smile/package.nix) cc @koppor
- [ ] [`confy`](https://github.com/NixOS/nixpkgs/tree/master/pkgs/applications/misc/confy/default.nix) cc @michaelgrahamevans
- [ ] [`gnome-builder`](https://github.com/NixOS/nixpkgs/tree/master/pkgs/applications/editors/gnome-builder/default.nix) cc @bobby285271, @hedning, @jtojnar, @dasj19, @amaxine ([`meson.post_install()` will not be sufficient](https://gitlab.gnome.org/GNOME/gnome-builder/-/merge_requests/609))
- [ ] [`wike`](https://github.com/NixOS/nixpkgs/tree/master/pkgs/applications/misc/wike/default.nix) cc @samalws
- [ ] [`parlatype`](https://github.com/NixOS/nixpkgs/tree/master/pkgs/applications/audio/parlatype/default.nix) cc @alexshpilkin, @melchips
- [ ] [`gnome-frog`](https://github.com/NixOS/nixpkgs/tree/master/pkgs/applications/misc/gnome-frog/default.nix) cc @foo-dogsquared
- [ ] #309704
- [ ] [`eartag`](https://github.com/NixOS/nixpkgs/tree/master/pkgs/applications/audio/eartag/default.nix) cc @foo-dogsquared
- [x] [`torrential`](https://github.com/NixOS/nixpkgs/tree/master/pkgs/applications/networking/p2p/torrential/default.nix) cc @xiorcale, @davidak, @bobby285271 (https://github.com/davidmhewitt/torrential/pull/201)
- [ ] [`blanket`](https://github.com/NixOS/nixpkgs/tree/master/pkgs/applications/audio/blanket/default.nix) cc @onny
- [x] [`gnome-sound-recorder`](https://github.com/NixOS/nixpkgs/tree/master/pkgs/desktops/gnome/apps/gnome-sound-recorder/default.nix) cc @bobby285271, @hedning, @jtojnar, @dasj19, @amaxine (https://gitlab.gnome.org/World/vocalis/-/commit/16f76bb39c31f733d27af47e58fa4aeddc5504f3)
- [ ] [`blackbox-terminal`](https://github.com/NixOS/nixpkgs/tree/master/pkgs/applications/terminal-emulators/blackbox-terminal/default.nix) cc @chuangzhu, @linsui
- [ ] [`gabutdm`](https://github.com/NixOS/nixpkgs/tree/master/pkgs/applications/networking/gabutdm/default.nix) cc @Aleksanaa
- [ ] [`giara`](https://github.com/NixOS/nixpkgs/tree/master/pkgs/applications/networking/giara/default.nix) cc @dasj19
- [x] [`video-trimmer`](https://github.com/NixOS/nixpkgs/tree/master/pkgs/applications/video/video-trimmer/default.nix) cc @doronbehar (https://gitlab.gnome.org/YaLTeR/video-trimmer/-/merge_requests/12)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/302605
