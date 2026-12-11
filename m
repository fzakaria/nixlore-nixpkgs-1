From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] shellhub-agent: 0.32.0 -> 0.33.0
Date: Fri, 11 Dec 2026 01:16:44 +0000
Message-ID: <600576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600576
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211011644.iGKmgfXRGsohJBVCGslIHet8usuX6lraqW-5txzqGiQ@z>

Update shellhub-agent from 0.32.0 to 0.33.0.

Changelogs:
- https://github.com/shellhub-io/shellhub/releases/tag/v0.32.1
- https://github.com/shellhub-io/shellhub/releases/tag/v0.32.2
- https://github.com/shellhub-io/shellhub/releases/tag/v0.33.0

Diff: https://github.com/shellhub-io/shellhub/compare/v0.32.0...v0.33.0

Agent changes:
- v0.32.1: on a redirect, the agent does not send its device token to another hostname, over a protocol downgrade, or after the third redirect (shellhub-io/shellhub#8125).
- v0.32.1: when an SSH connection closes, the agent kills the whole process group of the session (shellhub-io/shellhub#8136).
- v0.32.2: one keepalive loop per SSH connection; `KEEPALIVE_INTERVAL=0` no longer crashes the agent (shellhub-io/shellhub#8163).
- v0.33.0: the agent reads `HTTPS_PROXY`, `HTTP_PROXY` and `NO_PROXY` and connects to the server through `http(s)://` or `socks5(h)://` proxies (shellhub-io/shellhub#8224).
- v0.33.0: connector `exec` and heredoc sessions end when the client disconnects (shellhub-io/shellhub#8226).

The breaking items in the release notes (`/mcp` auth, `PATCH /api/devices/{uid}` removal, the server Ed25519 host key and SSH algorithm policy) apply to the server only. The proxy support is a behavior change: an agent with proxy variables in its environment now uses them. The NixOS module does not set these variables.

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
