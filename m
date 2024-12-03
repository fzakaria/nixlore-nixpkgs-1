From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd-run0: PAM failure after successful auth
Date: Tue, 03 Dec 2024 23:21:36 +0000
Message-ID: <361592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361592
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Ive encountered a weird issue with systemd-run0 after todays unstable update

it authenticated successfully, but fails afterwards for an unknown reason
```
# journal
Dez 03 23:14:05 9l-zephyr polkitd[10673]: Registered Authentication Agent for unix-process:13230:124666 (system bus name :1.164 [/run/current-system/sw/bin/pkttyagent --notify-fd 10 --fallback], object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_GB.UTF-8)
Dez 03 23:14:05 9l-zephyr polkitd[10673]: 23:14:05.334: Registered Authentication Agent for unix-process:13230:124666 (system bus name :1.164 [/run/current-system/sw/bin/pkttyagent --notify-fd 10 --fallback], object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_GB.UTF-8)
Dez 03 23:14:05 9l-zephyr .gnome-shell-wr[4881]: polkitAuthenticationAgent: Received 2 identities that can be used for authentication. Only considering one.
Dez 03 23:14:08 9l-zephyr polkitd[10673]: Operator of unix-session:2 successfully authenticated as unix-user:9l to gain TEMPORARY authorization for action org.freedesktop.systemd1.manage-units for system-bus-name::1.163 [/etc/profiles/per-user/9l/bin/run0 echo] (owned by unix-user:9l)
Dez 03 23:14:08 9l-zephyr polkitd[10673]: 23:14:08.007: Operator of unix-session:2 successfully authenticated as unix-user:9l to gain TEMPORARY authorization for action org.freedesktop.systemd1.manage-units for system-bus-name::1.163 [/etc/profiles/per-user/9l/bin/run0 echo] (owned by unix-user:9l)
Dez 03 23:14:08 9l-zephyr systemd[1]: Starting /nix/store/b1wvkjx96i3s7wblz38ya0zr8i93zbc5-coreutils-9.5/bin/echo...
Dez 03 23:14:08 9l-zephyr (echo)[13252]: pam_warn(systemd-run0:account): function=[pam_sm_acct_mgmt] flags=0x8000 service=[systemd-run0] terminal=[/dev/pts/3] user=[root] ruser=[<unknown>] rhost=[<unknown>]
Dez 03 23:14:08 9l-zephyr (echo)[13252]: PAM failed: Authentication failure
Dez 03 23:14:08 9l-zephyr (echo)[13252]: run-u163.service: Failed to set up PAM session: Operation not permitted
Dez 03 23:14:08 9l-zephyr (echo)[13252]: run-u163.service: Failed at step PAM spawning /nix/store/b1wvkjx96i3s7wblz38ya0zr8i93zbc5-coreutils-9.5/bin/echo: Operation not permitted
Dez 03 23:14:08 9l-zephyr systemd[1]: run-u163.service: Main process exited, code=exited, status=224/PAM
Dez 03 23:14:08 9l-zephyr systemd[1]: run-u163.service: Failed with result 'exit-code'.
Dez 03 23:14:08 9l-zephyr systemd[1]: Failed to start /nix/store/b1wvkjx96i3s7wblz38ya0zr8i93zbc5-coreutils-9.5/bin/echo.
```
## Steps To Reproduce

Steps to reproduce the behavior:

1. use nixos-unstable @ 55d15ad12a74eb7d4646254e13638ad0c4128776
2. run `run0`

## Expected behavior

run command elevated

## Screenshots

![image](https://github.com/user-attachments/assets/796af3c6-73cf-46c1-9949-6964d49a4872)

## Additional context

## Metadata
```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.1-cachyos, NixOS, 25.05 (Warbler), 25.05.20241203.55d15ad`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.2`
 - nixpkgs: `/nix/store/vqhkmj60457j8nrw9vb94ln40rkic1p6-source`
```
## Notify maintainers

@flokli @kloenk

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/361592
