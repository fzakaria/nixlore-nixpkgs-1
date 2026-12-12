From: "mimame" <mimame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] jbrowse: adopt and modernize
Date: Sat, 12 Dec 2026 11:58:41 +0000
Message-ID: <601292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601292
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212115841.SdGhUIWefakMVCo-YOQCdNgmh67C3WaQeXim3uKNCPg@z>

The package has had no maintainer since benwbooth was dropped from
maintainer-list.nix. I adopt it and fix a desktop entry that has been
broken since the 3.6.5 -> 4.3.0 bump.

The desktop entry: jbrowse 4 moved `--no-sandbox` from the Exec line of
the .desktop file into the AppRun script. The old pattern
`substituteInPlace --replace 'Exec=AppRun --no-sandbox'` therefore
stopped matching, and `--replace` only warns when the pattern is
missing. The installed entry shipped `Exec=AppRun %U`. AppRun is a
script inside the extracted AppImage, not a command on PATH, so
launching from a desktop menu failed. The rewrite matches the current
Exec line and uses `--replace-fail`.

The bundled icon is 256x256 while it was installed under
hicolor/512x512, so the icon dir is fixed too.

The desktop entry now also declares `x-scheme-handler/jbrowse`. The app
accepts `jbrowse://` links as command line arguments, and without the
handler no launcher knows to route those links to it.

The rest is style: `hash` instead of `sha256`, a changelog link, an
updateScript, and dropping `unshareIpc = false`, which restates the
buildFHSEnv default (bwrap shares the IPC namespace unless
`--unshare-ipc` is passed). The updateScript passes
`--use-github-releases`: the releases.atom feed nix-update reads by
default only lists recent releases, and upstream currently floods it
with 5.0 betas, so a plain run exits 1 without ever seeing the stable
4.3.0.

Verified: the full build runs on x86_64-linux. In the result, `bin`
carries only `jbrowse-desktop`; the desktop entry reads
`Exec=jbrowse-desktop %U`, declares the `jbrowse` scheme handler, and
passes `desktop-file-validate`; the icon is a 256x256 PNG under
`hicolor/256x256`; and the app starts under Xvfb and keeps running. On aarch64-darwin: the downloaded 4.3.0 AppImage
hashes to the declared sha256, and `nix-update jbrowse
--use-github-releases` reports "already 4.3.0". The app itself is an
Electron GUI, so no deeper smoke than launching was attempted.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Desktop entry checked with `desktop-file-validate` on the built output.
  - [x] updateScript run against the live package.

### AI disclosure

The inspection (AppImage extraction, hash check, linux build, nix-update
run), the expression changes and this text were produced with OpenCode
running qwen3.8-flash, per the `Assisted-by` trailer. The maintainer
reviews every line before this PR is marked ready.

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601292
base-commit: d5d2a6db8cd5e0b62eea45aa4163c3f5aaf76056
