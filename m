From: "koyfm" <koyfm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] solaar: order user service after graphical-session.target
Date: Sat, 12 Dec 2026 12:48:41 +0000
Message-ID: <601326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601326
X-GitHub-Login: koyfm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212124841.wGPoeIsUuV-bzvz_oD34HlWsfmOXTGbSxUeMY0JGYgM@z>

The user service is `WantedBy=graphical-session.target` but was only ordered `After=dbus.service`, so it can start before the graphical session is up. Solaar then exits with `cannot open display`, and although `Restart=on-failure` brings it back, I've seen saved device settings (DPI, onboard profiles) not get applied after that restart. @Svenum
```
systemd[2693]: Started Solaar, the open source driver for Logitech devices.
solaar[2820]: cannot open display:
systemd[2693]: solaar.service: Main process exited, code=exited, status=1/FAILURE
systemd[2693]: solaar.service: Failed with result 'exit-code'.
systemd[2693]: solaar.service: Scheduled restart job, restart counter is at 1.
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/601326
base-commit: dbaa3cd017689b25b77c33159b6bed67818c92d3
