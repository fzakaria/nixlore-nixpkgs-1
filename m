From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] berd: init at 0.6.5
Date: Thu, 29 Oct 2026 18:04:11 +0000
Message-ID: <580616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580616
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261029180411.Gjob6vi4qJ8R-az_1h5lvnErajd_jjYxzAEkaqr9Vs0@z>

Depends on #580909 (`block-catch`); only the last commit is new.

Adds `berd`, [Berd](https://github.com/block/berd): Block's open-source desktop app for working with AI agents, built on Goose. It's built from source for Linux and macOS.

It's built like upstream's release (`release.yml`: the `berdctl` feature, every Block-service gate off, no updater, telemetry off until the user opts in), with these differences:
- The `goosed` sidecar is nixpkgs' `goose-cli` instead of goose built from the commit in `goose-backend.lock.json`. Berd only needs `goose serve`; 0.6.5 works with goose 1.55. I asked upstream which goose releases a Berd release supports (block/berd#456).
- sherpa-onnx (voice) is linked from nixpkgs: a line in each of two `Cargo.toml` files selects its `shared` feature instead of prebuilt static libraries downloaded by the build script (block/berd#449).
- Upstream's `no-managed-acp-tools` and `no-bb-cli-install` features are on, so the app doesn't download Node.js and npm packages at runtime or try to symlink `berdctl` into `/usr/local/bin`. Agents like `claude-agent-acp` come from nixpkgs.
- Linux: the `.desktop` file runs the wrapper (`berd`) and gets `Categories=Development;Utility;`; upstream's is empty (block/berd#450).
- macOS: Catch, the global-shortcut sidecar, is `block-catch` instead of the prebuilt binary upstream's script downloads. The prompt that offers to move the app to `/Applications` is skipped, as upstream already does for debug builds: the app lives in the Nix store, and nix-darwin or Home Manager link it (block/berd#457).

`berdctl`, the CLI that controls a running Berd, is in `bin/` next to `berd`. `passthru.tests.sidecars` checks the layout on both platforms, every sidecar and that no updater catalog is bundled.

The check phase runs the Rust test lanes of upstream's `just tauri-test`, now including the whole `berd-call` voice crate; its tests get coreutils instead of `/bin/cat` and friends, and 10 that need things the sandbox doesn't have (`/sys` on aarch64-linux; Siri, CoreAudio and ACLs set with `/bin/chmod` on macOS) are skipped by name. On macOS the app also bundles Berd Call (`berd-call`), as upstream's release does since 0.6.5. Besides the builds I ran the app on all three platforms: it starts, connects to goose, and a chat with a local model (llama-server) gets a reply. Voice works too: upstream's Parakeet model tests and speech-to-text benchmark and a Pocket text-to-speech round trip pass on x86_64-linux, aarch64-linux and aarch64-darwin.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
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

*Prepared with Claude Code (claude-opus-5-5); the commit carries an `Assisted-by:` trailer.*

---
GitHub: https://github.com/NixOS/nixpkgs/pull/580616
base-commit: 2d375837c9f27c84c597315999a9a504cf395f79
