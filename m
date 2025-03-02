From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] frigate: 0.14.1 -> 0.15.0
Date: Sun, 02 Mar 2025 01:08:55 +0000
Message-ID: <386266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386266
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/blakeblackshear/frigate/releases/tag/v0.15.0

The config is now copied to `/run/frigate/config` and writable to the frigate user, so it can do migrations and so you can change settings in the web frontend. They will however not be persisted and you need to sync them back or they will be lost on restart.

Testing:
- [x] Dummy camera capture
- [x] Coral Detector
- [x] OpenVINO detector (converted models are here: https://shells.darmstadt.ccc.de/~hexa/omz/) config
<pre>
  detectors.ov = {
    type = "openvino";
    device = "AUTO";
  };
  model = {
    width = 300;
    height = 300;
    input_tensor = "nhwc";
    input_pixel_format = "bgr";
    path = "/var/lib/frigate/openvino-model/ssdlite_mobilenet_v2.xml";
    labelmap_path = "${config.services.frigate.package}/share/frigate/coco_91cl_bkgr.txt";
  };
  </pre>
- [x] System metrics (General/Storage/Camera)
- [x] Anonymous Usage
- [x] Semantic Search (model download succeeds, runs with whatever backend onnxruntime provides)
- [x] User management

Things that do not work:
- Restarting from the webui (would require a patch to exit from the MainPID with a custom exit code)
- Logs (would require journal permissions)
- ROCM Detector (x86_64-linux only, missing migraphx python bindings)

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux (tests are crashing :eyes:)
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/386266
base-commit: b67a41097afc83442150638ae825c9e1e741ce9f
