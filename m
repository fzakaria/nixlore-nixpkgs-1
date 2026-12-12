From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] treewide: install desktop entries (Rust packages)
Date: Sat, 12 Dec 2026 17:28:25 +0000
Message-ID: <601434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601434
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212172825.4k_sRD9fAAQqHvfJHOemkuiw4ZtvkPjaEh0GfTFcgnc@z>

These Rust GUI packages did not install the desktop entry that upstream supplies. Thus the applications were not in application menus or launchers. This PR installs the upstream desktop entries, and the icons where upstream supplies them. It does the Rust part of the tracking issue NixOS/nixpkgs#581798.

| package | desktop entry | icon | changes to the entry |
|---|---|---|---|
| `furtherance` | yes | SVG | none |
| `hyprshell` | settings editor | PNG in `share/pixmaps` (not square) | `Exec=/usr/bin/hyprshell` -> `hyprshell` |
| `mpv-subs-popout` | yes | SVG | none |
| `openmeters` | yes | SVG | none |
| `pw-viz` | yes | upstream supplies none | none |
| `servo` | yes | SVG | build path in `Exec` -> `servoshell` |
| `snx-rs` | `snx-rs-gui` | theme icon `network-vpn` | `/usr/bin/snx-rs-gui` -> `snx-rs-gui` |
| `voxtype` (also `voxtype-vulkan`) | `voxtype-configure` | theme icon | none. The upstream launcher script is installed and wrapped with `voxtype` and `notify-send` in `PATH` |
| `wayscriber` | yes | PNG in 16, 22, 24, 64, 128 | none. The configurator is not built, thus its entry is not installed |
| `wleave` | yes | theme icon | none |

Not in this PR:

- `oku`: master already installs its desktop entry.
- `awatcher`: the desktop entry is for the `bundle` feature (tray and server). nixpkgs does not build this feature.

`desktop-file-validate` shows errors in the upstream entries of `mpv-subs-popout` (`Categories=Multimedia;Video`), `pw-viz` (`Audio` without `AudioVideo`) and `wleave` (`Version=0.7.0`, `Categories=Application;`). This PR does not change these entries. The fixes go upstream.

## Things done

- Built on platform:
  - [x] x86_64-linux
- [x] Examined the `share/applications` and `share/icons` outputs of each package, and the `Exec` lines after substitution.
- [x] Ran `desktop-file-validate` on each installed entry.

Assisted-by: Claude:claude-fable-5-2

https://claude.ai/code/session_01RbKyH5ZECseFi6mcaxnTQ5

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601434
base-commit: 1d767f3f8571d5178b2ddf240b8b94dae99ef078
