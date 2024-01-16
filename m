From: "auctumnus" <auctumnus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pywalfox-native: `pywalfox install` fails
Date: Tue, 16 Jan 2024 19:27:25 +0000
Message-ID: <281377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281377
X-GitHub-Login: auctumnus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The package `pywalfox-native` requires an "install" step which is not currently in the package. Attempting to perform this imperatively fails:

```
autumn@birch ~> pywalfox install
Successfully removed manifest at: /home/autumn/.mozilla/native-messaging-hosts/pywalfox.json
Copied manifest to: /home/autumn/.mozilla/native-messaging-hosts/pywalfox.json
Set daemon executable path to: /nix/store/3al04ncj4haz5hxm7jj1b1mvzbz5dmk1-pywalfox-native-2.7.4/lib/python3.11/site-packages/pywalfox/bin/main.sh
Failed to set executable permissions on: /nix/store/3al04ncj4haz5hxm7jj1b1mvzbz5dmk1-pywalfox-native-2.7.4/lib/python3.11/site-packages/pywalfox/bin/main.sh
	[Errno 30] Read-only file system: '/nix/store/3al04ncj4haz5hxm7jj1b1mvzbz5dmk1-pywalfox-native-2.7.4/lib/python3.11/site-packages/pywalfox/bin/main.sh'

Try setting the permissions manually using: chmod +x
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `pywalfox-native`.
2. Run `pywalfox install`.

### Expected behavior
Theoretically, this should be run for the user, without the user needing to run it. I'm not sure what `pywalfox install` needs, exactly, but in any case `pywalfox install` needs to be able to be run at some point.

### Notify maintainers

@tsandrini 

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.68, NixOS, 23.11 (Tapir), 23.11.20231220.d65bcea`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/281377
