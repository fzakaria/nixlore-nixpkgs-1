From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: 6.4.13.2309 -> 6.5.1.2550
Date: Wed, 25 Jun 2025 18:28:36 +0000
Message-ID: <419757.r2959221263@nixpkgs.nixlore.dev>
In-Reply-To: <419757@nixpkgs.nixlore.dev>
References: <419757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419757#pullrequestreview-2959221263
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/4206c4cb56751df534751b058295ea61357bbbaa/pkgs#package-updates

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [x] executables tested on `x86_64-linux`
- [x] any change of upstream are verified
- [ ] all depending packages build
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [x] patches that are remotely available are fetched rather than vendored

More: Tested with Plasma5/X11/Pulseaudio on a NixOS 25.05 machine, after cherry-picking the commit onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/4206c4cb56751df534751b058295ea61357bbbaa) (unchecked means "not tested"):

- [x] sidebar loads (albeit empty on my installation, cf. https://github.com/NixOS/nixpkgs/issues/344931 )
- [x] audio is "detected" by zoom: microphone VU-meter shows amplitude
- [x] audio is produced: "Test speaker" generates audible ting-a-ling
- [x] other participant's audio in video conference is audible
- [x] other participants can hear me
- [x] sending camera picture in video conference works
- [x] participant's camera video is received in video conference
- [x] screen sharing sends screen to other participants
- [ ] participant's shared screen is displayed
- [x] "Participants" dialog box is shown (cf. https://github.com/NixOS/nixpkgs/issues/116355 , **see below**)
- [x] settings dialog is shown/useable  (cf. https://github.com/NixOS/nixpkgs/pull/410244 )
- [x] SSO works: Zoom starts Firefox, then Firefox calls back to Zoom after login, as usual
- [x] reading team chat messages works as expected
- [x] writing team chat messages works
- [ ] sidebar shows content
- [ ] Pipewire
- [ ] Wayland
- [ ] xdg-desktop-portal (cf. https://github.com/NixOS/nixpkgs/issues/359533 )
- [ ] Darwin

##### Possible improvements

Clearing the environment variable `LANG` (cf. https://github.com/NixOS/nixpkgs/pull/410244 ) in `extraPreBwrapCmds` seems no longer necessary: In my test, the settings dialog looks nice and usable even with `LANG=de_DE.UTF-8`.  Apparently, Zoom finally fixed that bug.

##### Comments

Clearing the environment variable `QT_PLUGIN_PATH` (cf. https://github.com/NixOS/nixpkgs/pull/116821 ) in `extraPreBwrapCmds` is still necessary, otherwise graphical problems arise.

Zoom lost most of my local zoom settings when I updated (but a few survived).  That's not fatal for me, but a notable annoyance.  It might also have been a strange one-time issue on my side; I haven't tried to reproduce it.

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
