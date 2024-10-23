From: "atbarry" <atbarry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kavita: Changing user option results in error
Date: Wed, 23 Oct 2024 01:58:41 +0000
Message-ID: <350600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350600
X-GitHub-Login: atbarry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Changing the services.kavita.user option to that of a normal user results in the error
```
Failed assertions:
       - Exactly one of users.users.foo.isSystemUser and users.users.foo.isNormalUser must be set.
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Set services.kavita.user = "foo" (a normal user)

### Expected behavior
Due to how I have a drive mounted under a user, I usually just end up changing the "user" option for services so that they can access the drive. For example in the [docs](https://wiki.nixos.org/wiki/Jellyfin#Allow_Jellyfin_to_read_external_drives) for jellyfin this  is the recommended solution. The expected behavior would be to not throw an error when changing the user.

### Additional context
In the [kavita.nix](https://github.com/NixOS/nixpkgs/blob/89172919243df199fe237ba0f776c3e3e3d72367/nixos/modules/services/web-apps/kavita.nix#L94), the value "isSystemUser" always appears to be to true. Compare to [jellyfin.nix](https://github.com/NixOS/nixpkgs/blob/89172919243df199fe237ba0f776c3e3e3d72367/nixos/modules/services/misc/jellyfin.nix#L144) there is a makeIf to conditionally set "isSystemUser"

### Notify maintainers
@nevivurn @Misterio77

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.48, NixOS, 24.05 (Uakari), 24.05.20241006.ecbc1ca`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - nixpkgs: `/nix/store/5cypwijbjdxmr4i7ckpq1in7f09547fc-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/350600
