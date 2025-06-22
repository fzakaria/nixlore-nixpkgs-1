From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] v4l-utils: 1.24.1 -> 1.30.1 (and thereby drop edid-decode)
Date: Sun, 22 Jun 2025 17:08:21 +0000
Message-ID: <419046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419046
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This updates `v4l-utils` and `libv4l=v4l-utils.override { withGUI=false; }` [to the newest version](https://git.linuxtv.org/v4l-utils.git/plain/ChangeLog?h=v4l-utils-1.30.1).  This brings some changes:

*   `v4l-utils` [now requires meson for building](https://git.linuxtv.org/v4l-utils.git/commit/?id=c252c887c4e390fd7fd8b9f059680e5de3b5f540).

    Unfortunatelly, there are two bugs in the source's meson configuration that cause files to be copied into the wrong derivation outputs.  Those are now fixed with `substituteInPlace`.  [I've already submitted patches upstream](https://lore.kernel.org/linux-media/867c4d2e-7871-4280-8c89-d4b654597f32@public-files.de/T/).

*   We create a separate `v4l-utils.doc` package, as `/share/doc` now contains 6 MiB of HTML documentation.
*   The feature `gconv` is enabled (automatically by our default meson configuration), which -- according to [upstream's `README.md`](https://git.linuxtv.org/v4l-utils.git/tree/README.md?h=v4l-utils-1.30.1&id=9bdabf8793f40e5df74435b2df94b5567b55805d#n69) -- adds content to "decode Japanese DVB tables".
*   New program `v4l2-tracer`: [Was available in the sources before the update](https://git.linuxtv.org/v4l-utils.git/tree/utils/v4l2-tracer?h=v4l-utils-1.24.1&id=8799081b143627c9c09dea0c60ad3d1cc17cc848), but didn't get build (I don't know why).
*   New program `edid-decode`, [replacing the separate package `edid-decode`](https://git.linuxtv.org/v4l-utils.git/commit/?id=363495b6df0dc30a0d63d49720ebbfa33f65c91f).  An alias entry is added for this replacement.

While we're at it, this pull request also

*   [uses qt6 instead of qt5](https://git.linuxtv.org/v4l-utils.git/commit/?id=ac99ab1b812d7a68ad078e42f49035a7671a6433)
*   [replaces `${pname}` with string literals](https://github.com/NixOS/nixpkgs/pull/336172)
*   replaces `rec` with `finalAttrs`
*   adds myself as maintainer

This pull request might replace https://github.com/NixOS/nixpkgs/pull/408927 .  Dear @MisileLab : *I'm really sorry*.  I haven't seen your pull request before I've already prepare mine.  Would you mind this one taking over and replacing yours?

Notifying `v4l-utils` maintainer @codyopel: Would you mind having me as co-maintainer?

Notifying `edid-decode` maintainer @Madouura: Would you like to join `v4l-utils` maintainership?

Notifying maintainers of some random packages that depend on `v4l-utils` (sorry for bugging you, but this update changes a lot and `v4l-utils` appears to be an important dependency, and I want to avoid breaking other packages):

*   @emilazy (`ffmpeg`)
*   @7c6f434c (`mplayer`)
*   @alois31 (`vlc`)

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.

More:

* [x] The output of `v4l2-ctl --list-formats-ext -d /dev/video0` seems alright.
* [x] `dvbv5-zap --adapter=0 --channel=channels.dvbv5 --pat --output=/tmp/output.ts $CHANNEL_NAME` records some TV into the output file as expected (tested with dvb-t2 and dvb-s2).
* [x] `qv4l2` starts up and looks nice, so qt6 seems to work alright (I haven't tested any hardware access with this program).
* [x] `dvbv5-scan --get_frontend --nit ${dtv-scan-tables}/share/dvbv5/dvb-t/${SOME_TRANSPONDER_FILE}` finds a lot of dvb-t channels, as it should.
* [x] `dtv-scan-tables` builds (it uses `${v4l-utils}/bin/dvb-format-convert` during the build).
* [x] `mpv av://v4l2:/dev/video0` shows a webcam's video stream.
* [x] I'm regularly using something like `ffmpeg -f v4l2 -framerate 30 -video_size 1280x720 -input_format mjpeg -i /dev/video0 -vf 'scale=4*iw:-1,crop=1280:720,format=yuv420p' -f v4l2 /dev/video9` to zoom my webcam's picture and feed it into a v4l2-loopback device.  This still works.
* [x] `mpv dvb://$CHANNEL` works (tested with dvb-s).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/419046
base-commit: bf0680d24a81a0ae33b2bcc7eb1a98c5883c5ed4
