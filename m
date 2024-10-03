From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Espanso not working on Wayland with NVIDIA GPU
Date: Thu, 03 Oct 2024 18:50:45 +0000
Message-ID: <346221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346221
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

@pitkling, I tried on another system with NVDIA GPU.

[Espanso](https://search.nixos.org/packages?channel=unstable&show=espanso-wayland&from=0&size=50&sort=relevance&type=packages&query=espanso) is failing to start on Wayland with NVIDIA GPU. Works fine with Intel/AMD integrated graphics, tested on two different systems with different NVIDIA GPUs.
This is a follow-up to https://github.com/NixOS/nixpkgs/issues/249364#issuecomment-2390686018.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Turn on Wayland and Espanso on a system like [this](https://github.com/pbek/nixcfg/blob/2e46e5d08271330f2518f6312a6023c0c48ed98c/flake.nix#L111-L123) (but with Wayland turned on) with an NVIDIA GPU
2. Espanso is unable to start as service or unmanaged

`espanso log`:

```
20:20:13 [daemon(3136)] [INFO] reading configs from: "/home/omega/.config/espanso"
20:20:13 [daemon(3136)] [INFO] reading packages from: "/home/omega/.config/espanso/match/packages"
20:20:13 [daemon(3136)] [INFO] using runtime dir: "/home/omega/.cache/espanso"
20:20:13 [daemon(3136)] [INFO] system info: NixOS v24.11 - kernel: 6.6.52
20:20:13 [daemon(3136)] [WARN] keyboard layout watcher couldn't determine active layout.
20:20:13 [daemon(3136)] [INFO] watching for changes in path: "/home/omega/.config/espanso"
20:20:13 [daemon(3136)] [INFO] espanso version: 2.2.1
20:20:13 [daemon(3136)] [INFO] spawning the worker process...
20:20:13 [daemon(3136)] [INFO] binded to IPC unix socket: /home/omega/.cache/espanso/espansodaemonv2.sock
20:20:13 [worker(3150)] [INFO] reading configs from: "/home/omega/.config/espanso"
20:20:13 [worker(3150)] [INFO] reading packages from: "/home/omega/.config/espanso/match/packages"
20:20:13 [worker(3150)] [INFO] using runtime dir: "/home/omega/.cache/espanso"
20:20:13 [worker(3150)] [INFO] system info: NixOS v24.11 - kernel: 6.6.52
20:20:13 [worker(3150)] [INFO] binded to IPC unix socket: /home/omega/.cache/espanso/espansoworkerv2.sock
20:20:13 [worker(3150)] [INFO] using WaylandAppInfoProvider
20:20:13 [worker(3150)] [WARN] EVDEV backend is being used, but without enabling linux capabilities.
20:20:13 [worker(3150)] [WARN]   Although you CAN run espanso EVDEV backend as root, it's not recommended due
20:20:13 [worker(3150)] [WARN]   to security reasons. Espanso supports linux capabilities to limit the attack surface
20:20:13 [worker(3150)] [WARN]   area by only leveraging on the CAP_DAC_OVERRIDE capability (needed to work with
20:20:13 [worker(3150)] [WARN]   /dev/input/* devices to detect and inject text) and disabling it as soon as the
20:20:13 [worker(3150)] [WARN]   initial setup is completed.
20:20:13 [worker(3150)] [WARN] unable to determine keyboard layout automatically, please explicitly specify it in the configuration.
20:20:13 [worker(3150)] [INFO] using EVDEVSource
20:20:13 [worker(3150)] [INFO] monitoring the status of the daemon process
20:20:14 [worker(3150)] [INFO] Querying modifier status...
20:20:14 [worker(3150)] [ERROR] thread 'detect thread' panicked at 'called `Result::unwrap()` on an `Err` value: NoCompositor': espanso-detect/src/evdev/sync/wayland.rs:42
20:20:14 [worker(3150)] [ERROR] thread 'engine thread' panicked at 'unable to receive from the init_rx channel: RecvError': espanso/src/cli/worker/engine/funnel/mod.rs:124
20:20:14 [worker(3150)] [ERROR] Unable to block the LinuxEventLoop: receiving on an empty and disconnected channel
20:20:14 [worker(3150)] [ERROR] thread 'main' panicked at 'unable to run main eventloop: receiving on an empty and disconnected channel': espanso/src/cli/worker/mod.rs:160
20:20:14 [daemon(3136)] [ERROR] received unexpected exit code from worker 101, exiting
```

`journalctl --user -u espanso -b`:

[journalctl-espanso.log](https://github.com/user-attachments/files/17248631/journalctl-espanso.log)


`dmesg`:

[dmesg.log](https://github.com/user-attachments/files/17248606/dmesg.log)

### Expected behavior

Espanso is working like on Wayland systems without NVIDIA GPU, like mentioned [here](https://github.com/NixOS/nixpkgs/issues/249364#issuecomment-2390686018).

### Notify maintainers

@kimat @pyrox0 @n8henrie

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.52, NixOS, 24.11 (Vicuna), 24.11.20240929.06cf0e1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.8`
 - channels(root): `"nixos"`
 - nixpkgs: `/run/current-system/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/346221
