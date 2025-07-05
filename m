From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: 6.5.1.2550 -> 6.5.3.2773
Date: Sat, 05 Jul 2025 08:24:43 +0000
Message-ID: <422532.r2989636069@nixpkgs.nixlore.dev>
In-Reply-To: <422532@nixpkgs.nixlore.dev>
References: <422532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422532#pullrequestreview-2989636069
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/3016b4b15d13f3089db8a41ef937b13a9e33a8df/pkgs#package-updates

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [x] executables tested on `x86_64-linux`
- [x] any change of upstream are verified
- [x] the motives for any special packaging choices are documented
- [ ] all depending packages build
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [x] patches that are remotely available are fetched rather than vendored

More: Tested with Plasma5/X11/Pulseaudio on a NixOS 25.05 machine, after cherry-picking the commit onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/3016b4b15d13f3089db8a41ef937b13a9e33a8df) (unchecked means "not tested"):

- [x] sidebar loads (albeit empty on my installation, cf. https://github.com/NixOS/nixpkgs/issues/344931 )
- [x] audio is "detected" by zoom: microphone VU-meter shows amplitude
- [x] audio is produced: "Test speaker" generates audible ting-a-ling
- [x] other participant's audio in video conference is audible
- [x] other participants can hear me (*edit: tested later*)
- [x] sending camera picture in video conference works
- [x] participant's camera video is received in video conference
- [x] screen sharing sends screen to other participants
- [x] participant's shared screen is displayed
- [x] "Participants" dialog box is shown (cf. https://github.com/NixOS/nixpkgs/issues/116355 , **see below**)
- [x] settings dialog is shown/useable  (cf. https://github.com/NixOS/nixpkgs/pull/410244 , **see below**)
- [x] SSO works: Zoom starts Firefox, then Firefox calls back to Zoom after login, as usual
- [x] reading team chat messages works as expected
- [x] writing team chat messages works (*edit: tested later*)
- [ ] sidebar shows content
- [ ] Pipewire
- [ ] Wayland
- [ ] xdg-desktop-portal (cf. https://github.com/NixOS/nixpkgs/issues/359533 )
- [ ] Darwin

##### Possible improvements

Clearing the environment variable `LANG` (cf. https://github.com/NixOS/nixpkgs/pull/410244 ) in `extraPreBwrapCmds` seems no longer necessary: In my test, the settings dialog looks nice and usable even with `LANG=de_DE.UTF-8`.

Clearing the environment variable `QT_PLUGIN_PATH` (cf. https://github.com/NixOS/nixpkgs/pull/116355 ) in `extraPreBwrapCmds` seems no longer necessary: The "Participants" dialog box looks OK, also the list of chat participants (which was previously also broken with `QT_PLUGIN_PATH`).  However, I can only speak for Plasma5/X11.

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
