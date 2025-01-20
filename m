From: "CakeVision" <CakeVision@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cloudflare-warp: Couldn't register callback via update-desktop-database: No such file or directory (os error 2)
Date: Mon, 20 Jan 2025 17:09:03 +0000
Message-ID: <375347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375347
X-GitHub-Login: CakeVision
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

When trying to register a new warp connection to cloudflare, following their docs: https://developers.cloudflare.com/cloudflare-one/connections/connect-devices/warp/deployment/manual-deployment/, i tried running warp-cli registration new <my-team-name>, but the warp-cli seems to be unable to make or use the webhook. Any suggestions?
My setup is a nix vm hosted on proxmox 8.3.

### Steps to reproduce

- added warp-cli to both packages and services.cloudflare-warp.enable = true;
- As for the package, I tried moving it from home-manager to os in case that was causing the issue, but had no luck

### Expected behaviour

hook was supposed to listen for the callback of the browser

### Screenshots

![Image](https://github.com/user-attachments/assets/b812069e-a071-4eff-b43a-759bc8e5f3de)

### Relevant log output
```console
output of journalctl -u cloudflare-warp.service
 20 16:46:28 nixos systemd[1]: Started Cloudflare Zero Trust Client Daemon.
ian 20 16:46:28 nixos warp-svc[5314]: 2025-01-20T14:46:28.576Z  INFO warp::warp_service: Starting WarpService pid=5314
ian 20 16:46:28 nixos warp-svc[5314]: 2025-01-20T14:46:28.576Z  INFO warp::warp_service: Version: 2024.9.346.0
ian 20 16:46:28 nixos warp-svc[5314]: 2025-01-20T14:46:28.592Z DEBUG warp_settings::raw_settings: Loading settings from file "/var/lib/cloudflare-warp/settings.json"
ian 20 16:46:28 nixos warp-svc[5314]: 2025-01-20T14:46:28.592Z  INFO warp_settings::manager: User preferences not loaded e=No such file or directory (os error 2)
ian 20 16:46:28 nixos warp-svc[5314]: 2025-01-20T14:46:28.592Z DEBUG warp_settings::manager: Starting local policy file watch parent_path="/var/lib/cloudflare-warp"
ian 20 16:46:28 nixos warp-svc[5314]: 2025-01-20T14:46:28.596Z  WARN network_info::linux::dns_manager::dns_owner: Could not determine resolv.conf file owner: No comment line contained an owner sl>
ian 20 16:46:28 nixos warp-svc[5314]: 2025-01-20T14:46:28.604Z DEBUG dex::status: Starting API request loop
ian 20 16:46:28 nixos warp-svc[5314]: 2025-01-20T14:46:28.605Z DEBUG warp::warp_service: Main loop refactor feature enabled
ian 20 16:46:28 nixos warp-svc[5314]: 2025-01-20T14:46:28.605Z DEBUG watchdog: warp::watchdog: Kicking off watchdog
ian 20 16:46:28 nixos warp-svc[5314]: 2025-01-20T14:46:28.606Z DEBUG actor_watchdog: Initializing watchdog actor
ian 20 16:46:28 nixos warp-svc[5314]: 2025-01-20T14:46:28.606Z DEBUG actor_alternate_network: Initializing alternate network actor
ian 20 16:46:28 nixos warp-svc[5314]: 2025-01-20T14:46:28.606Z DEBUG actor_main_loop_compat: Initializing main loop compat actor
ian 20 16:46:28 nixos warp-svc[5314]: 2025-01-20T14:46:28.606Z DEBUG actor_connectivity: Initializing connectivity actor
ian 20 16:46:28 nixos warp-svc[5314]: 2025-01-20T14:46:28.608Z  INFO main_loop: warp_net::ipc: Bound ipc socket name="warp_service" path="/run/cloudflare-warp/warp_service"
ian 20 16:46:28 nixos warp-svc[5314]: 2025-01-20T14:46:28.608Z  INFO main_loop: warp::warp_service: Warp IPC listening on "warp_service"
ian 20 16:46:28 nixos warp-svc[5314]: 2025-01-20T14:46:28.608Z  INFO firewall::engine: Firewall engine running
ian 20 16:46:28 nixos warp-svc[5314]: 2025-01-20T14:46:28.608Z  WARN network_info::linux::dns_manager::dns_owner: Could not determine resolv.conf file owner: No comment line contained an owner sl>
ian 20 16:46:28 nixos warp-svc[5314]: 2025-01-20T14:46:28.617Z  WARN main_loop: warp::warp_service: Failed to load Registration error=OsError(Os { code: 2, kind: NotFound, message: "No such file >
ian 20 16:46:28 nixos warp-svc[5314]: 2025-01-20T14:46:28.617Z DEBUG network_info::linux::power_notifier: Initializing dbus connection
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.57, NixOS, 24.11 (Vicuna), 24.11.20241020.1997e4a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - nixpkgs: `/home/cake/.nix-defexpr/channels/nixpkgs`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/375347
