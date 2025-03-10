From: "ProxyVT" <ProxyVT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steam: failed to load steamui.so
Date: Mon, 10 Mar 2025 15:38:14 +0000
Message-ID: <388721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388721
X-GitHub-Login: ProxyVT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Steam fails to open with error message: `"Fatal Error: Failed to load steamui.so"`.

### Steps to reproduce

1. Add `steam` package via configuration or nix command.
2. Run `steam` from cli, or .desktop launcher.

### Expected behaviour

Normal start from cli or .desktop launcher without errors.

### Screenshots

![Image](https://github.com/user-attachments/assets/15bf59bd-f6f6-4a8e-8491-513e4a7df237)

### Relevant log output

```console
steam.sh[4797]: Running Steam on nixos 25.05 64-bit
steam.sh[4797]: STEAM_RUNTIME is enabled automatically
setup.sh[4856]: Steam runtime environment up-to-date!
steam.sh[4797]: Log already open
steam.sh[4797]: Using supervisor /home/ulad/.local/share/Steam/ubuntu12_32/steam-runtime/amd64/usr/bin/steam-runtime-supervisor
steam.sh[4797]: Steam client's requirements are satisfied
CProcessEnvironmentManager is ready, 6 preallocated environment variables.
[2025-03-10 18:16:19] Startup - updater built Jan 28 2025 00:50:36
[2025-03-10 18:16:19] Startup - Steam Client launched with: '/home/ulad/.local/share/Steam/ubuntu12_32/steam' '-srt-logger-opened'
03/10 18:16:19 minidumps folder is set to /tmp/dumps
03/10 18:16:19 Init: Installing breakpad exception handler for appid(steam)/version(1738026274)/tid(4916)
Looks like steam didn't shutdown cleanly, scheduling immediate update check
[2025-03-10 18:16:19] Loading cached metrics from disk (/home/ulad/.local/share/Steam/package/steam_client_metrics.bin)
[2025-03-10 18:16:19] Using the following download hosts for Public, Realm steamglobal
[2025-03-10 18:16:19] 1. https://client-update.fastly.steamstatic.com, /, Realm 'steamglobal', weight was 900, source = 'update_hosts_cached.vdf'
[2025-03-10 18:16:19] 2. https://client-update.akamai.steamstatic.com, /, Realm 'steamglobal', weight was 100, source = 'update_hosts_cached.vdf'
[2025-03-10 18:16:19] 3. https://client-update.steamstatic.com, /, Realm 'steamglobal', weight was 1, source = 'baked in'
[2025-03-10 18:16:19] Checking for update on startup
[2025-03-10 18:16:19] Checking for available updates...
[2025-03-10 18:16:19] Downloading manifest: https://client-update.fastly.steamstatic.com/steam_client_ubuntu12
[2025-03-10 18:16:19] Manifest download: send request
[2025-03-10 18:16:20] Manifest download: waiting for download to finish
[2025-03-10 18:16:20] Manifest download: finished
[2025-03-10 18:16:20] Download skipped: /steam_client_ubuntu12 version 1738026274, installed version 1738026274, existing pending version 0
[2025-03-10 18:16:20] Nothing to do
[2025-03-10 18:16:20] Verifying installation...
[2025-03-10 18:16:20] Performing checksum verification of executable files
[2025-03-10 18:16:22] Verification complete
UpdateUI: skip show logodlmopen steamui.so failed: /lib32/libmount.so.1: version `MOUNT_2_40' not found (required by /lib32/libgio-2.0.so.0)
Failed to load steamui.so - dlerror(): (null)
[2025-03-10 18:16:35] Shutdown
```

### Additional context

Issue similar to #384622 and I can reproduce it with latest LTS kernel (6.12).


### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.18, NixOS, 25.05 (Warbler), 25.05.20250307.36fd87b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/ulad/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/ulad/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/ulad/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/ulad/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/zm68nasdmai8qzgzlb55m10mrl93dzqd-lix-2.91.1/share`
 - nixpkgs: `/nix/store/pqgpwakx0m4r75zg34954w5mwi5shg89-source`

### Notify maintainers

@Atemu
@K900 
@mkg20001  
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
GitHub: https://github.com/NixOS/nixpkgs/issues/388721
