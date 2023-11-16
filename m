From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] liquidsoap: 2.1.4 -> 2.2.2, update dependencies, clean up
Date: Thu, 16 Nov 2023 07:13:50 +0000
Message-ID: <267817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267817
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This PR updates liquidsoap to 2.2.2 and updates its dependencies

liquidsoap has switched build system to dune, so a PR moving to using our dune infrastructure might come later.

Dependencies packaged are now as follows:

* [ ] liquidsoap-libs-extra
* [ ] liquidsoap-libs
### liquidsoap-core
#### Required
* [x] ocaml
* [x] dtools
* [x] duppy
* [x] mm
* [x] re
* [x] ocurl
* [x] cry
* [x] camomile
* [x] uri
* [x] fileutils
* [x] menhirLib
* [x] metadata
* [x] dune-build-info
* [ ] liquidsoap-lang
* [x] ppx_string
#### Optional
* [x] alsa
* [x] ao
* [x] bjack
* [x] camlimages
* [ ] ctypes-foreign
* [x] dssi
* [x] faad
* [x] fdkaac
* [x] ffmpeg
* [x] flac
* [x] frei0r
* [x] gd
* [x] graphics
* [x] gstreamer
* [x] imagelib
* [x] inotify
* [ ] irc-client-unix
* [ ] jemalloc
* [x] ladspa
* [x] lame
* [x] lastfm
* [x] lilv
* [x] lo
* [x ]mad
* [x] magic
* [ ] memtrace
* [ ] mem_usage
* [x] ogg
* [x] opus
* [ ] osc-unix
* [x] portaudio
* [x] posix-time2
* [x] pulseaudio
* [ ] prometheus-liquidsoap
* [x] samplerate
* [x] shine
* [x] soundtouch
* [x] speex
* [x] srt
* [x] ssl
* [x] taglib
* [ ] tls-liquidsoap
* [x] theora
* [ ] sdl-liquidsoap
* [x] vorbis
* [x] yaml
* [x] xmlplaylist
### liquidsoap-lang Required
* [ ] dune-site
* [x] sedlex
* [x] menhir
### tls-liquidsoap
* [ ] tls
* [ ] ca-certs
### prometheus-liquidsoap
* [ ] prometheus-app
* [ ] cohttp-lwt-unix
### sdl-liquidsoap
* [x] tsdl
* [x] tsdl-image
* [x] tsdl-ttf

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
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/267817
base-commit: dcb049a67e680ed09a3fa3e5af3fc410e80ca415
