From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: 6.3.6.6315 -> 6.3.10.7150
Date: Mon, 24 Feb 2025 12:13:58 +0000
Message-ID: <369514.r2636901578@nixpkgs.nixlore.dev>
In-Reply-To: <369514@nixpkgs.nixlore.dev>
References: <369514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369514#pullrequestreview-2636901578
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/32fb99ba93fea2798be0e997ea331dd78167f814/pkgs#package-updates

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on x86-64
- [x] executables tested on x86-64
- [ ] all depending packages build
- [ ] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [ ] patches that are remotely available are fetched rather than vendored

##### Comments

I prepared the following testing environment:

* x86-64
* cherry-picked the commit onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/32fb99ba93fea2798be0e997ea331dd78167f814)
* placed the resulting package into `systemPackages` of an existing and up-to-date NixOS 24.11 installation
* Login in X11/Plasma5 with PulseAudio

Tested the following functions successfully:

* audio is "detected" by zoom: microphone VU-meter shows amplitude
* audio is produced: "Test speaker" generates audible ting-a-ling
* sending camera picture in video conference works
* participant's camera video is received in video conference
* screen sharing sends screen to other participants
* screen sharing of other participant is shown
* reading team chat messages works as expected
* SSO works: Zoom starts Firefox, then Firefox calls back to Zoom after login, as usual

I did not test the following functions and/or bindings

* receiving participant's audio in video conference
* Pipewire
* Wayland
* non x86-64

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
