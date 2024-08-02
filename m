From: "Rutherther" <Rutherther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild: logs confusing errors in chrooted environment
Date: Fri, 02 Aug 2024 09:52:46 +0000
Message-ID: <331729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331729
X-GitHub-Login: Rutherther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When `nixos-rebuild` is ran inside of a chrooted environment, it logs errors because systemd is not running. This error does not actually prevent the command from completion, but as it's often last messages in the output, it leads to confusion. People think the command failed.

This was introduced by adding `systemd-run` inside of #258571.

### Steps To Reproduce
1. Chroot into a nixos installation with nixos-enter
2. Run nixos-rebuild boot (note you might have to also execute `unset SUDO_USER` before, as there is another PAM related issue, when the `SUDO_USER` is set, and sudo doesn't work in chroot. This happens regularly to users who use the nixos installation ISOs now)
3. Get this at the end of the log:
```
System has not been booted with systemd as init system (PID 1). Can't operate.
Failed to connect to bus: Host is down
```
Alternatively, if you use a bootloader that logs something, such as grub, you will also get updating grub menu message: `updating GRUB 2 menu...`

If ran with verbose, you can also observe, correctly
```
Skipping systemd-run to switch configuration since it is not working in target host.
```

If users checked the error code, they would discover it is zero. But not many users do that, and expect errors to mean the script failed.

### Expected behavior
I would expect a message after the errors that says the errors are actually fine, that they were properly handled by the `nixos-rebuild` logic.

CC @thiagokokada

---
GitHub: https://github.com/NixOS/nixpkgs/issues/331729
