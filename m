From: "Omoroca13" <Omoroca13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: boot.loader.grub.extraFiles broken when used with mirroredBoots
Date: Mon, 03 Jun 2024 11:23:11 +0000
Message-ID: <316881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316881
X-GitHub-Login: Omoroca13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
boot.loader.grub.extraFiles are not getting copied to the paths defined in boot.loader.grub.mirroredBoots but instead get copied to /boot.

### Steps To Reproduce
Steps to reproduce the behavior:
1. have any mirroredBoots defined:
```
boot.loader.grub.mirroredBoots = [
  { devices = [ "nodev" ]; path = "/ESP1"; }
  { devices = [ "nodev" ]; path = "/ESP2"; }
];
```
2. add a extraFiles
```
boot.loader.grub.extraFiles = [
  "memtest.efi" = "${pkgs.memtest86plus}/memtest.efi";
];
```
3. rebuild
4. observer file in /boot instead of paths in mirroredBoots.
```
ls /boot
memtest.efi
ls /ESP1
EFI  grub  kernels  background.png  converted-font.pf2
ls /ESP2
EFI  grub  kernels  background.png  converted-font.pf2
```

### Expected behavior
Copy files to paths defined in mirroredBoots.

### Additional context
Probably this comes from this commit:
https://github.com/NixOS/nixpkgs/commit/f12b216574f5dfd6f26a8be5b19661e89d92c983

Mentioned by nh2 in:
https://github.com/NixOS/nixpkgs/pull/220263#discussion_r1580177486

So it would seem this would be enough to fix this?
replace
`${pkgs.coreutils}/bin/install -Dp "${v}" "${efi.efiSysMountPoint}/"${escapeShellArg n}`
with
`${pkgs.coreutils}/bin/install -Dp "${v}" "@bootPath@/"${escapeShellArg n}`

I am not sure where /boot is coming from tho.

### Notify maintainers

@samueldr 
@nh2 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32, NixOS, 24.05 (Uakari), 24.05.675.805a384895c6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos-24.05, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/316881
