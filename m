From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] shellhub-agent: 0.32.0 -> 0.32.2
Date: Fri, 11 Dec 2026 01:16:44 +0000
Message-ID: <600576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600576
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211011644.jaG95V6SIVsvQTIrbfY9w3_wjyqlP1qHB2Zbg2tbTIo@z>

Update shellhub-agent from 0.32.0 to 0.32.2.

Changelog: https://github.com/shellhub-io/shellhub/releases/tag/v0.32.1, https://github.com/shellhub-io/shellhub/releases/tag/v0.32.2
Diff: https://github.com/shellhub-io/shellhub/compare/v0.32.0...v0.32.2

Agent changes are fixes only:
- v0.32.1: on a redirect, the agent does not send its device token to another hostname, over a protocol downgrade, or after the third redirect (shellhub-io/shellhub#8125).
- v0.32.1: when an SSH connection closes, the agent kills the whole process group of the session (shellhub-io/shellhub#8136).
- v0.32.2: one keepalive loop per SSH connection; `KEEPALIVE_INTERVAL=0` no longer crashes the agent (shellhub-io/shellhub#8163).

The breaking items in the v0.32.1 notes (`/mcp` auth, `PATCH /api/devices/{uid}` removal) are server API changes and do not apply to the agent. Thus this is safe to backport to release-26.11.

A new test (`TestDisconnect_KillsTheCommandsBackgroundChildren`) runs `sleep` and `mv` in the session shell. `preCheck` points them to `coreutils`, as for the other host mode tests, so all tests run.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy]. Claude Code (claude-opus-5-5) did the update, the tests, and drafted this description. The commit has an `Assisted-by:` trailer.
- Built on platform (tested on x86_64-linux only):
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests

---
GitHub: https://github.com/NixOS/nixpkgs/pull/600576
base-commit: e353c1182a03116ab466431d643f0b197fb34e94
