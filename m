From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gsd: replace with opengsd 1.23.0
Date: Sun, 01 Nov 2026 22:06:31 +0000
Message-ID: <581972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581972
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261101220631.9PmNjo2mzuaemqNbkkpiTQxCSy_OyglpBVbGqVI79Sk@z>

The archived [gsd-2 repository](https://github.com/gsd-build/gsd-2) directs users to OpenGSD Pi. Replace `gsd` 3.0.0 with `opengsd` 1.23.0 and add `gsd = opengsd` so existing configurations use the replacement. OpenGSD restarted release numbering at 1.0.0.

The new package uses the pnpm workspace build and compiles the Rust engine from source. It uses Nixpkgs' default `nodejs` for the build, native headers, and CLI wrappers, replacing Node.js 22. It preserves `gsd` and `gsd-cli`, installs the upstream MCP server, repairs workspace links, and removes unused platform binaries.

[OpenGSD Pi release notes](https://github.com/open-gsd/gsd-pi/releases/tag/v1.23.0)

Tracking: #581880

Validation on x86_64-linux with Node.js 24.21.0:

- `nix-build -A opengsd --no-out-link` and `nix-build -A gsd --no-out-link` produce the same output.
- The install checks verify the CLI version and load the native addon.
- Runtime checks pass for `gsd --version`, `gsd-cli --version`, and `gsd --help`. The native PTY module spawns Node.js 24 successfully.
- Neither the build dependency graph nor the runtime closure contains Node.js 22.
- The packaged MCP server completes initialization and lists tools. The packaged web server returns HTTP 200 and HTML.
- `nixfmt --check` and `git diff --check` pass. The package and alias also evaluate on aarch64-darwin, without a Darwin build.

AI assistance: Codex (gpt-6.1-sol) produced the packaging changes, PR text, and temporary runtime smoke checks.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/581972
base-commit: 92214e5713f34069a1499f62478ae5856d6c91d4
