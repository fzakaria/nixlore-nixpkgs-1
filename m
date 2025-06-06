From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: 6.4.10.2027 -> 6.4.13.2309
Date: Fri, 06 Jun 2025 15:28:19 +0000
Message-ID: <414415.r2905275798@nixpkgs.nixlore.dev>
In-Reply-To: <414415@nixpkgs.nixlore.dev>
References: <414415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414415#pullrequestreview-2905275798
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/c2a03962b8e24e669fb37b7df10e7c79531ff1a4/pkgs#package-updates

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [x] executables tested on `x86_64-linux`
- [x] any change of upstream are verified
- [ ] all depending packages build
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [x] patches that are remotely available are fetched rather than vendored

I also tested in Plasma5/X11/Pulseaudio on a NixOS 25.05 machine, after cherry-picking the commit onto [a recent `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/c2a03962b8e24e669fb37b7df10e7c79531ff1a4) (unchecked means "not tested"):

- [x] sidebar loads (albeit empty on my installation, cf. https://github.com/NixOS/nixpkgs/issues/344931 )
- [x] audio is "detected" by zoom: microphone VU-meter shows amplitude
- [x] audio is produced: "Test speaker" generates audible ting-a-ling
- [x] other participant's audio in video conference is audible
- [x] other participants can hear me
- [x] sending camera picture in video conference works
- [x] participant's camera video is received in video conference
- [x] screen sharing sends screen to other participants
- [x] participant's shared screen is displayed
- [x] "Participants" dialog box is shown (cf. https://github.com/NixOS/nixpkgs/issues/116355 )
- [x] reading team chat messages works as expected
- [x] settings dialog is shown/useable  (cf. https://github.com/NixOS/nixpkgs/pull/410244 )
- [x] SSO works: Zoom starts Firefox, then Firefox calls back to Zoom after login, as usual
- [x] writing team chat messages
- [ ] sidebar shows content
- [ ] Pipewire
- [ ] Wayland
- [ ] xdg-desktop-portal (cf. https://github.com/NixOS/nixpkgs/issues/359533 )
- [ ] Darwin

##### Comments

Clearing the environment variables `QT_PLUGIN_PATH` (cf. https://github.com/NixOS/nixpkgs/pull/116821 ) and `LANG` (cf. https://github.com/NixOS/nixpkgs/pull/410244 ) in `extraPreBwrapCmds` is still necessary, otherwise graphical problems arise.

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
