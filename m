From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] godot3: fix updateScript
Date: Fri, 11 Dec 2026 12:32:43 +0000
Message-ID: <600773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600773
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update bot logs:
https://nixpkgs-update-logs.nixos.org/godot3/2026-12-08.log
https://nixpkgs-update-logs.nixos.org/godot3-server/2026-12-10.log
https://nixpkgs-update-logs.nixos.org/godot3-mono/2026-12-03.log
https://nixpkgs-update-logs.nixos.org/godot3-mono-server/2026-12-10.log
https://nixpkgs-update-logs.nixos.org/godot3-debug-server/2026-12-10.log
https://nixpkgs-update-logs.nixos.org/godot3-headless/2026-12-10.log
https://nixpkgs-update-logs.nixos.org/godot3-mono-headless/2026-12-10.log
https://nixpkgs-update-logs.nixos.org/godot3-mono-export-templates/2026-12-10.log
https://nixpkgs-update-logs.nixos.org/godot3-mono-debug-server/2026-12-10.log
https://nixpkgs-update-logs.nixos.org/godot3-export-templates/2026-12-10.log

This change fixes the updateScript for every `godot3` variant: on `godot3` and its non-mono variants, the update script failed at the glue step because the X11 build needs a display. On the `godot3-mono` variants, the bot fell back to the generic updater, which tried a Godot 4 version (4.7.2 or 4.8-stable).

`nix-shell maintainers/scripts/update.nix --argstr package <attr>` now works as expected for every `godot3` variant.

Assisted-by: Claude Code (claude-opus-5-5)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/600773
base-commit: 054505e67ce321cdfb51cd0e6b8eeb4f3b1b2901
