From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: 6.3.10.7150 -> 6.3.11.7212
Date: Tue, 04 Mar 2025 14:29:03 +0000
Message-ID: <386670.r2657802758@nixpkgs.nixlore.dev>
In-Reply-To: <386670@nixpkgs.nixlore.dev>
References: <386670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386670#pullrequestreview-2657802758
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### https://github.com/NixOS/nixpkgs/tree/ba487dbc9d04e0634c64e3b1f0d25839a0a68246/pkgs#package-updates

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
* cherry-picked the commit onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/ba487dbc9d04e0634c64e3b1f0d25839a0a68246)
* placed the resulting package into `systemPackages` of an existing and up-to-date NixOS 24.11 installation
* Login in X11/Plasma5 with PulseAudio

Tested the following functions successfully:

* audio is "detected" by zoom: microphone VU-meter shows amplitude
* audio is produced: "Test speaker" generates audible ting-a-ling
* other participant's audio in video conference is audible
* other participants can hear me
* sending camera picture in video conference works
* participant's camera video is received in video conference
* screen sharing sends screen to other participants
* reading/writing team chat messages works as expected
* SSO works: Zoom starts Firefox, then Firefox calls back to Zoom after login, as usual

I did not test the following functions and/or bindings

* screen sharing of other participant
* Pipewire
* Wayland
* non x86-64

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
