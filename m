From: "fnune" <fnune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `warp-taskbar` from `pkgs.cloudflare-warp` expects `/usr/share/warp/images` to be a directory and crashes
Date: Mon, 08 Jul 2024 08:40:23 +0000
Message-ID: <325470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325470
X-GitHub-Login: fnune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

```
 ~/.home.nix [134] => warp-taskbar
2024-07-08T08:36:45.080Z  INFO ThreadId(01) warp_taskbar::linux: App started
2024-07-08T08:36:45.081Z  INFO ThreadId(01) warp_net::ipc: Connected to ipc socket name="cloudflare-warp/warp_service" path="/run/cloudflare-warp/warp_service"
2024-07-08T08:36:45.081Z DEBUG ThreadId(01) warp_ipc::client: Initialized IPC Client
2024-07-08T08:36:45.081Z DEBUG ThreadId(01) warp_ipc::client: Setting updates callback
2024-07-08T08:36:45.081Z DEBUG ThreadId(01) warp_ipc::client: Setting status callback
2024-07-08T08:36:45.081Z  INFO ThreadId(01) warp_taskbar::ipc: GetAppSettings
2024-07-08T08:36:45.081Z  INFO ThreadId(01) warp_taskbar::ipc: GetDaemonStatus
2024-07-08T08:36:45.081Z  INFO ThreadId(02) warp_taskbar::ipc: status=Success fn_name="GetAppSettings"
2024-07-08T08:36:45.081Z  INFO ThreadId(02) warp_taskbar::ipc: operation_mode=WarpWithDnsOverHttps
2024-07-08T08:36:45.081Z  INFO ThreadId(02) warp_taskbar::ipc: onboarding=true
2024-07-08T08:36:45.081Z  INFO ThreadId(02) warp_taskbar::ipc: switch_locked=false
2024-07-08T08:36:45.081Z  INFO ThreadId(02) warp_taskbar::ipc: organization_locked=false
2024-07-08T08:36:45.081Z  INFO ThreadId(01) warp_taskbar::ipc: GetOrganization
2024-07-08T08:36:45.081Z  INFO ThreadId(02) warp_taskbar::ipc: Received status status=Disconnected(Manual)
2024-07-08T08:36:45.081Z  INFO ThreadId(02) warp_taskbar::ipc: GetStatus status=Success
2024-07-08T08:36:45.081Z  INFO ThreadId(02) warp_taskbar::ipc: status=Success fn_name="GetOrganization"
2024-07-08T08:36:45.081Z  INFO ThreadId(02) warp_taskbar::ipc: organization="memfault"
2024-07-08T08:36:45.081Z  INFO ThreadId(01) warp_taskbar::ipc: GetSupportUrl
2024-07-08T08:36:45.081Z  INFO ThreadId(01) warp_taskbar::ipc: GetVirtualNetworks
2024-07-08T08:36:45.081Z  INFO ThreadId(31) warp_taskbar::ipc: status=Success fn_name="GetSupportUrl"
2024-07-08T08:36:45.081Z  INFO ThreadId(31) warp_taskbar::ipc: Check support_url ""
2024-07-08T08:36:45.081Z  INFO ThreadId(31) warp_taskbar::ipc: support_url url=""
2024-07-08T08:36:45.174Z  INFO ThreadId(36) warp_taskbar::main_window: theme_name: "Breeze"
2024-07-08T08:36:45.174Z  INFO ThreadId(36) warp_taskbar::main_window: theme is light: true
2024-07-08T08:36:45.183Z ERROR ThreadId(36) warp_taskbar::error_window: Terminating app, error "\"/usr/share/warp/images\" is not directory"
2024-07-08T08:36:45.183Z ERROR ThreadId(36) warp_taskbar::error_window: Terminating app, error "\"/usr/share/warp/images\" is not directory"

# [...] Redacted: the same line many more times

2024-07-08T08:36:45.268Z ERROR ThreadId(36) warp_taskbar::error_window: Terminating app, error "\"/usr/share/warp/images\" is not directory"
2024-07-08T08:36:45.268Z ERROR ThreadId(36) warp_taskbar::error_window: Terminating app, error "\"/usr/share/warp/images\" is not directory"

thread 'tokio-runtime-worker' has overflowed its stack
fatal runtime error: stack overflow
[1]    177967 IOT instruction (core dumped)  warp-taskbar
```

Could be considered a bug in `warp-taskbar`, but should the Nix package appease it?

### Steps To Reproduce

Steps to reproduce the behavior:

1. Install `pkgs.cloudflare-warp`
2. Run `warp-taskbar`

### Expected behavior

App works, no coredumps.

### Notify maintainers

@marcusramberg @devpikachu

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.12, NixOS, 24.05 (Uakari), 24.05.20240706.49ee0e9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/store/as2lprmykdsqs41yijzdb19asn6iv4g9-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/325470
