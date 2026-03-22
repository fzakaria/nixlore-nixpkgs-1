From: "NeverBehave" <NeverBehave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wifiman: init at 1.2.8
Date: Sun, 22 Mar 2026 07:06:35 +0000
Message-ID: <371556.c4105700316@nixpkgs.nixlore.dev>
In-Reply-To: <371556@nixpkgs.nixlore.dev>
References: <371556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371556#issuecomment-4105700316
X-GitHub-Login: NeverBehave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Status Update

Teleport VPN (WireGuard tunnel) is now working end-to-end. That's the main feature I care about — if anyone else is interested, the current branch is functional (huge thanks to Claude for the debugging marathon).

To be fair I don't know whether how I can make it more aligned with nixpkgs packing philosophy here so I will still mark this as draft until I have more ideas (or anyone can work on this)

### How to run it (for now)
```bash
# Build
NIXPKGS_ALLOW_UNFREE=1 nix build .#wifiman --impure

# Start daemon (requires root for WireGuard interface creation)
sudo result/bin/wifiman-desktopd &

# Launch GUI
result/bin/wifiman-desktop
```
State is stored in `/var/lib/wifiman/` by default (override with `WIFIMAN_STATE_DIR` env var).

### Findings & workarounds

**Daemon /proc/self/exe resolution**: The Go daemon resolves `/proc/self/exe` to locate its working directory and writes state (logs, configs, device data) there. Since the nix store is read-only, the wrapper copies the daemon binary to a writable directory (`/var/lib/wifiman/`) and symlinks the read-only companion files.

**Bundled `wg` is a custom Go binary, not standard wireguard-tools**: Its output format differs (appends `(Linux kernel)` suffix to interface names). More importantly, the daemon calls `wg show interfaces`, gets a space-separated list, then concatenates *all* of them into a single `wg show <iface1> <iface2> transfer` call — which is invalid when multiple WG interfaces exist (e.g. a Tailscale interface alongside the wifiman one). The package now includes a `wg` wrapper that filters `wg show interfaces` to only return wifiman-managed interfaces (prefix `wg*`).

**resolvconf conflict on NixOS**: The bundled `wg-quick` calls `resolvconf` for DNS setup. If `openresolv` is in PATH, its `resolvconf` reports "disabled on this system" on NixOS (which uses systemd-resolved), causing `wg-quick` to fail and roll back the entire tunnel. The fix is simply not including `openresolv` in the daemon's PATH — the system's `resolvconf` from systemd-resolved works fine.

**GIO_EXTRA_MODULES for TLS**: The GUI is a Tauri app (Rust + WebKitGTK). On NixOS, `GIO_EXTRA_MODULES` must be set to point to `glib-networking` so the webview can make HTTPS connections. Standard requirement for WebKitGTK apps on NixOS.

**Config files need to be writable**: The `.env` files are copied (not symlinked) from the nix store on first run, since the daemon modifies them at runtime.

### What doesn't work

**WiFi scanning / Signal tab**: The daemon uses raw nl80211 netlink sockets (Go netlink library) for WiFi scanning — it does NOT shell out to `iw` or `nmcli`. Manual scanning with both tools works fine on the system. This appears to be an upstream compatibility issue with their netlink implementation and is not something we can fix in packaging.

### Future work

- A NixOS module with a systemd service would be the proper way to manage the daemon lifecycle (instead of manual `sudo`)
- The `wg` wrapper is only created on first run; if upstream fixes the multi-interface issue, the wrapper in `/var/lib/wifiman/wg` would need to be manually deleted to pick up changes
