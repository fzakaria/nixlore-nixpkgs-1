From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `systemctl kexec` stopped working
Date: Wed, 02 Oct 2024 17:21:01 +0000
Message-ID: <345978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345978
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Seems systemd added extra checks to `systemctl` that make it fail before our custom `prepare-kexec.service` runs.
```
Oct 02 16:35:28 ip-10-0-2-111.ec2.internal systemctl[2974]: No kexec kernel loaded and autodetection failed.
Oct 02 16:35:28 ip-10-0-2-111.ec2.internal systemctl[2974]: Automatic loading works only on systems booted with EFI.
Oct 02 16:35:28 ip-10-0-2-111.ec2.internal systemd[1]: deploy-user-data.service: Main process exited, code=exited, status=1/FAILURE
Oct 02 16:35:28 ip-10-0-2-111.ec2.internal systemd[1]: deploy-user-data.service: Failed with result 'exit-code'.
Oct 02 16:35:28 ip-10-0-2-111.ec2.internal systemd[1]: Failed to start deploy-user-data.service.
```
### Steps To Reproduce
```
nixos-rebuild boot && systemctl kexec
```
### Expected behavior

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/kexec.nix gets pulled in and then kexec happens.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/345978
