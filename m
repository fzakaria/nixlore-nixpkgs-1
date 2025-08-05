From: "ar7ch" <ar7ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Warp-taskbar crashes because GTK or does not find its files.
Date: Tue, 05 Aug 2025 17:12:30 +0000
Message-ID: <336280.c3155955678@nixpkgs.nixlore.dev>
In-Reply-To: <336280@nixpkgs.nixlore.dev>
References: <336280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336280#issuecomment-3155955678
X-GitHub-Login: ar7ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still have this issue on NixOS 25.05 (`nixpkgs2505.url = "github:nixos/nixpkgs?ref=nixos-25.05";`)

```
❯ warp-taskbar
2025-08-05T17:09:40.922Z  INFO ThreadId(01) warp_taskbar::linux: App started
2025-08-05T17:09:40.922Z  INFO ThreadId(01) warp_net::ipc: Connected to ipc socket name="cloudflare-warp/warp_service" path="/run/cloudflare-warp/warp_service"
2025-08-05T17:09:40.922Z DEBUG ThreadId(01) warp_ipc::client: Initialized IPC Client
2025-08-05T17:09:40.922Z DEBUG ThreadId(01) warp_ipc::client: Setting updates callback
2025-08-05T17:09:40.922Z DEBUG ThreadId(01) warp_ipc::client: Setting status callback
2025-08-05T17:09:40.922Z  INFO ThreadId(01) warp_taskbar::ipc: GetAppSettings
2025-08-05T17:09:40.922Z  INFO ThreadId(01) warp_taskbar::ipc: GetDaemonStatus
2025-08-05T17:09:40.924Z  INFO ThreadId(16) warp_taskbar::ipc: status=Success fn_name="GetAppSettings"
2025-08-05T17:09:40.924Z  INFO ThreadId(16) warp_taskbar::ipc: operation_mode=WarpWithDnsOverHttps
2025-08-05T17:09:40.924Z  INFO ThreadId(16) warp_taskbar::ipc: onboarding=true
2025-08-05T17:09:40.924Z  INFO ThreadId(16) warp_taskbar::ipc: switch_locked=false
2025-08-05T17:09:40.924Z  INFO ThreadId(16) warp_taskbar::ipc: organization_locked=false
2025-08-05T17:09:40.924Z  INFO ThreadId(01) warp_taskbar::ipc: GetOrganization
2025-08-05T17:09:40.924Z  INFO ThreadId(16) warp_taskbar::ipc: Received status status=Connected
2025-08-05T17:09:40.924Z  INFO ThreadId(16) warp_taskbar::ipc: GetStatus status=Success
2025-08-05T17:09:40.924Z  INFO ThreadId(02) warp_taskbar::ipc: status=Success fn_name="GetOrganization"
2025-08-05T17:09:40.924Z  INFO ThreadId(02) warp_taskbar::ipc: organization="cloudlinux"
2025-08-05T17:09:40.924Z  INFO ThreadId(01) warp_taskbar::ipc: GetSupportUrl
2025-08-05T17:09:40.924Z  INFO ThreadId(01) warp_taskbar::ipc: GetVirtualNetworks
2025-08-05T17:09:40.924Z  INFO ThreadId(16) warp_taskbar::ipc: status=Success fn_name="GetSupportUrl"
2025-08-05T17:09:40.924Z  INFO ThreadId(16) warp_taskbar::ipc: Check support_url ""
2025-08-05T17:09:40.924Z  INFO ThreadId(16) warp_taskbar::ipc: support_url url=""
2025-08-05T17:09:40.985Z  INFO ThreadId(20) warp_taskbar::main_window: theme_name: "Adwaita-dark"
2025-08-05T17:09:40.985Z  INFO ThreadId(20) warp_taskbar::main_window: theme is light: false
2025-08-05T17:09:41.015Z ERROR ThreadId(20) warp_taskbar::error_window: Terminating app, error "\"/usr/share/warp/images\" is not directory"
2025-08-05T17:09:41.015Z ERROR ThreadId(20) warp_taskbar::error_window: Terminating app, error "\"/usr/share/warp/images\" is not directory"
# the same error repeating a hundred more times...
thread 'tokio-runtime-worker' has overflowed its stack
fatal runtime error: stack overflow
```
