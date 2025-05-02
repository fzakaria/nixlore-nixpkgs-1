From: "srd424" <srd424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "this system does not support the kernel namespaces that are required for sandboxing" when running in nspawn
Date: Fri, 02 May 2025 17:25:26 +0000
Message-ID: <405256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405256
X-GitHub-Login: srd424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Putting this here mostly as documentation for other people searching, but also on the off-chance someone thinks it's worth fixing in nix (it's arguably not a nix bug.) If not, feel free to insta-close and just leave it as reference!

Trying to run builds in "modern" systemd-nspawn yields the familiar "_this system does not support the kernel namespaces that are required for sandboxing_." This seems to be down to a change in systemd/nspawn at some point in the last couple of years, see the following links for more info:

https://bugzilla.redhat.com/show_bug.cgi?id=2210335#c10
https://github.com/systemd/systemd/issues/27994
https://kinvolk.io/blog/2018/04/towards-unprivileged-container-builds#the-exception-of-procfs-and-sysfs

I've tested with nix 2.18 and 2.24, but from what I can see the relevant code hasn't changed at all since. 

## Workaround

The following config _in the container_ seems to work around this:
```
  systemd.services.nix-daemon = {
    preStart = "mount proc -t proc /proc";
  };
```

This currently actually applies to the whole container I think, which is probably not ideal (and may have some security implications.) I'm going to experiment and see if it's possible to get systemd to detach a mount namespace for nix-daemon and do this there, will report back.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/405256
