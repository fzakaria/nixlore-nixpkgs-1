From: "korfuri" <korfuri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `services.gitlab-runner-clear-docker-cache` configures a broken service
Date: Mon, 23 Jun 2025 09:57:20 +0000
Message-ID: <420020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420020
X-GitHub-Login: korfuri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

When enabling `services.gitlab-runner-clear-docker-cache.enable` a new service is configured, `gitlab-runner-clear-docker-cache.service` which runs on a timer and simply starts the `clear-docker-cache` command, provided by `gitlab-runner`. This command is a shell script with a shebang of `#!/usr/bin/env bash`. However the service is not configured to have bash available, so unless it's present in systemPackages the service fails to start.

## Steps To Reproduce

```
services.gitlab-runner-clear-docker-cache.enable = true;
# with environment.systemPackages that does not provide a `bash` binary
```

Wait for the timer to hit, or start the service manually.

Logs include:

```
#  systemctl status gitlab-runner-clear-docker-cache.service
○ gitlab-runner-clear-docker-cache.service - Prune gitlab-runner docker resources
     Loaded: loaded (/etc/systemd/system/gitlab-runner-clear-docker-cache.service; linked; preset: ignored)
     Active: inactive (dead) since Mon 2025-06-23 00:00:02 CEST; 11h ago
 Invocation: 2f958aef455b4d41a24ec32fa6d46e45
TriggeredBy: ● gitlab-runner-clear-docker-cache.timer
   Main PID: 2212011 (code=exited, status=127)
         IO: 2.1M read, 0B written
   Mem peak: 2.1M
        CPU: 8ms

Jun 23 00:00:02 indri systemd[1]: Starting Prune gitlab-runner docker resources...
Jun 23 00:00:02 indri gitlab-runner-clear-docker-cache-start[2212016]: env: ‘bash’: No such file or directory
Jun 23 00:00:02 indri systemd[1]: gitlab-runner-clear-docker-cache.service: Main process exited, code=exited, status=127/n/a
Jun 23 00:00:02 indri systemd[1]: gitlab-runner-clear-docker-cache.service: Failed with result 'exit-code'.
Jun 23 00:00:02 indri systemd[1]: Failed to start Prune gitlab-runner docker resources.
Jun 23 00:00:02 indri systemd[1]: gitlab-runner-clear-docker-cache.service: Consumed 8ms CPU time, 2.1M memory peak, 2.1M read from disk.
```

## Expected behavior

The service runs successfully because dependencies are present.

## Metadata

```
$ nix-env --version
nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/korfuri/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/korfuri/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/korfuri/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/korfuri/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/3wjksgagl85ixhwxb3azbg12sqsp61in-lix-2.91.1/share
```

## Additional context

```
    "nixpkgs": {
      "locked": {
        "lastModified": 1713442664,
        "narHash": "sha256-LoExypse3c/uun/39u4bPTN4wejIF7hNsdITZO41qTw=",
        "owner": "nixos",
        "repo": "nixpkgs",
        "rev": "d764f230634fa4f86dc8d01c6af9619c7cc5d225",
        "type": "github"
      },
```

## Checklist

- [x] checked [latest Nix manual] \([source])
- [x] checked [open bug issues and pull requests] for possible duplicates

---
GitHub: https://github.com/NixOS/nixpkgs/issues/420020
