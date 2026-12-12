From: "marc-alexis-com" <marc-alexis-com@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] obsidian: fix font picker on Linux
Date: Sat, 12 Dec 2026 16:03:28 +0000
Message-ID: <601411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601411
X-GitHub-Login: marc-alexis-com
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Obsidian's font picker never shows the font actually installed, only Windows' and Mac's font names (Avenir, Menlo). Obsidian lists fonts through a native module, `get-fonts`, packed inside the `app.asar`. It needs `libstdc++` and `fontconfig`, but it can not find them on NixOS, and fails to load without any error shown to the user.

The fix is to run `autoPatchelf` on that module before repacking the `app.asar`.

Conflicts with #581843, which removes the asar extract/pack step this change relies on.

Smoke test: in Settings → Appearance → Text font → Manage, installed fonts are listed (before: only a fixed list of Windows/macOS names).

Made with Claude Code (claude-opus-5-5); I reviewed and tested the change.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].

nixpkgs-review result
Commit: `60d647bb801eb36f0a09c42952e4460d6ce89007`

`x86_64-linux`: ✅ 1 package built: obsidian

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601411
base-commit: 8dd8ae33c23c293cc1fe8512dbfc95766526a31f
