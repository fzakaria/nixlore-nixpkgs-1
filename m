From: "DuskyElf" <DuskyElf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Sun, 29 Nov 2026 17:09:38 +0000
Message-ID: <376299.r6103904687@nixpkgs.nixlore.dev>
In-Reply-To: <376299@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#pullrequestreview-6103904687
X-GitHub-Login: DuskyElf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reviewed head 4029d42. I did not build this locally. The PR is a draft, `doc/redirects.json` conflicts with master, and the current [nixpkgs run](https://github.com/NixOS/nixpkgs/actions/runs/44992618566) fails Eval on all three systems at the merge commit, so there is no clean build signal yet.

The main thing I would fix first is the split between the fetcher and the hook. `prefetch-bun-deps` writes an npm registry mirror (`<package>/manifest.json` plus `<package>/-/<tarball>`). `bunConfigHook` copies that tree into `BUN_INSTALL_CACHE_DIR` and runs `bun install --offline`. Bun's cache holds extracted `name@version` directories, not packuments ([global cache docs](https://bun.com/docs/pm/global-cache)). The HTTP server that could serve the mirror is in `src/main.rs` (`handle_connection` and `route`), but `TcpListener` is only imported and no listener is started. The two halves do not connect. The `bun pm cache pack` and `unpack` route in the latest comment could replace much of this custom fetcher.

Smaller findings:

- `bun-config-hook.sh` runs `patchShebangs node_modules/{*,.*}`. Bash expands `.*` to `.` and `..`, so this also patches the whole source tree one level up.
- `src/main.rs` accepts `sha384-` integrity strings in `integrity()`, but `verify_sri()` handles only sha512 and sha1. A sha384 lockfile entry fails late with "unsupported SRI algorithm".
- `hooks/default.nix` passes `bunInstallFlags`, `preBunInstall`, `os` and `cpu` through `fetchDeps`, but the fetcher only runs `prefetch-bun-deps`. The docs claim `preBunInstall` runs in both hooks, which is not true. `--shamefully-hoist` in the docs is a pnpm flag.
- `hooks/default.nix` propagates `prefetch-bun-deps` from `configHook`, so every package using bun builds a Rust binary it never runs. Only the fetcher needs it.
- `opencode/package.nix` and `opencode-desktop/package.nix` still have `hash = ""`; Nix reports a hash mismatch until those are filled in.

I can look again once the conflict and hashes are settled.
