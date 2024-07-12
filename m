From: "LordMZTE" <LordMZTE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: physlock on suspend prevents the system from suspending
Date: Fri, 12 Jul 2024 12:56:20 +0000
Message-ID: <326546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326546
X-GitHub-Login: LordMZTE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When physlock is enabled on suspend, and the system is suspended physlock will start, but the system will not suspend until the password is entered, after which it will suspend but be immediately unlocked upon resuming.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable physlock in the config:
```nix
services.physlock = {
  enable = true;
  lockOn.suspend = true;
  allowAnyUser = true;
};
```
2. Switch to the new system.
3. Suspend the system, for example by closing the lid or running `systemctl suspend`.
4. Observe the described behavior.

### Expected behavior
The system successfully suspends and physlock locks the screen upon resuming.

### Additional context
This may be a conflict with another service I'm running on my laptop (ASUS ROG Zephyrus S GX531GM),
since I have successfully used physlock on other machines without this issue.
Here're some suspects:
- hardware.nvidia.powerManagement
- services.supergfxd
- services.asusd
- services.power-profiles-daemon

### Notify maintainers

@oxij
@magnetophon

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.37, NixOS, 24.11 (Vicuna), 24.11.20240708.655a58a`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.4`
 - nixpkgs: `/nix/store/yzkx7gx2cn73dh3c7zg5rvgkp3yli1cd-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/326546
