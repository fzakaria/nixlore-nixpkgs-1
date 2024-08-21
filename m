From: "MunsMan" <MunsMan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nextcloud adminPassFile
Date: Wed, 21 Aug 2024 22:15:47 +0000
Message-ID: <336415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336415
X-GitHub-Login: MunsMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Unable to build the Nextcloud Service, if the password starts with a “-”.
Similar issue reported by NextCloud [issue](https://github.com/nextcloud/ansible-collection-nextcloud-admin/issues/7).
I guess the password was not properly escaped, but it took me hours to figure out, why my service wasn't work.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Storing a password starting with “-” in a sops-nix file
1. Setup Nextcloud for the first time with that password as `adminPassFile`


### Expected behavior
Should escape the password properly and just work.

### Additional context
```
Aug 21 23:48:30 mininix systemd[1]: Starting nextcloud-setup.service...
Aug 21 23:48:31 mininix nextcloud-setup-start[8795]:
Aug 21 23:48:31 mininix nextcloud-setup-start[8795]:   The "--admin-pass" option requires a value.
Aug 21 23:48:31 mininix nextcloud-setup-start[8795]:
```
### Notify maintainers

Sadly, there are no active maintainers listed, resulting in pinging randomly using git-blame…
@Ma27 @bachp @pennae @stuebinm 

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.40, NixOS, 24.11 (Vicuna), 24.11.20240716.ad0b5ee`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/70y8v9qfn34sdfsnwh3l9772lk4rpfiy-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/336415
