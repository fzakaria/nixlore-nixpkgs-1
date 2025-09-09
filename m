From: "drew-council" <drew-council@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui{,-beta}: Re-enable Wayland support
Date: Tue, 09 Sep 2025 17:57:37 +0000
Message-ID: <422792.c3271740087@nixpkgs.nixlore.dev>
In-Reply-To: <422792@nixpkgs.nixlore.dev>
References: <422792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422792#issuecomment-3271740087
X-GitHub-Login: drew-council
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to have broken CLI integration for me...

When running on X11 through XWayland, it would create a popup that prompts me for a password when I attempt to run `op read ...` for example.

However, on Wayland, no prompt appears and the application hangs.

Here are the logs with `OP_LOG_LEVEL=debug` of `1password` when I attempt to authenticate through the CLI integration:
```
INFO  2025-09-09T17:50:00.844+00:00 runtime-worker(ThreadId(30)) [1P:app/op-app/src/app/backend/lock_screen.rs:96] System unlock is enabled: true
INFO  2025-09-09T17:50:00.844+00:00 runtime-worker(ThreadId(30)) [1P:app/op-app/src/app/backend/lock_screen.rs:124] Sys auth status NotSetup
INFO  2025-09-09T17:50:09.675+00:00 runtime-worker(ThreadId(30)) [1P:native-messaging/op-native-core-integration/src/lib.rs:387] Extension connecting.
<hangs here>
```
Here are the logs for the working XWayland version:
```
INFO  2025-09-09T17:40:52.971+00:00 runtime-worker(ThreadId(4)) [1P:app/op-app/src/app/backend/lock_screen.rs:96] System unlock is enabled: true
INFO  2025-09-09T17:40:52.972+00:00 runtime-worker(ThreadId(10)) [1P:app/op-app/src/app/backend/lock_screen.rs:124] Sys auth status NotSetup
INFO  2025-09-09T17:41:04.812+00:00 runtime-worker(ThreadId(4)) [1P:native-messaging/op-native-core-integration/src/lib.rs:387] Extension connecting.
INFO  2025-09-09T17:41:12.979+00:00 runtime-worker(ThreadId(10)) [1P:app/op-app/src/app/backend/auth_prompt.rs:48] invoked auth prompt unlock
INFO  2025-09-09T17:41:12.980+00:00 runtime-worker(ThreadId(4)) [1P:app/op-app/src/app/backend/auth_prompt.rs:126] invoked password unlock in locked state
<prompts for password correctly>
```
I am on Hyprland and using NVIDIA.
