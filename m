From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Propagating neededForBoot to dependency filesystems?
Date: Fri, 09 Feb 2024 16:26:30 +0000
Message-ID: <287523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287523
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Currently, a `fileSystems` entry that depends on another one (e.g. a bind mount, an overlayfs, or a loop mount) may have `neededForBoot` set without the filesystem that it depends on having it set.

This means that only the dependent filesystem will be brought into the initrd fstab, so either booting will fail (because the bound directory or loop image doesn't exist) or the mounts will be set up wrong (e.g. in an overlayfs scenario, changes won't be persisted because the workdir and upperdir are on a tmpfs rather than the intended persistent filesystem).

### Steps To Reproduce
```
with import <nixpkgs> {};

testers.runNixOSTest {
  name = "neededforboot-propagation";
  nodes.machine.virtualisation.fileSystems = {
    "/overlay" = {
      fsType = "overlay";
      device = "overlay";
      neededForBoot = true;
      options = ["lowerdir=/ro" "upperdir=/rw/upper" "workdir=/rw/work"];
      depends = ["/ro" "/rw"];
    };
    "/ro" = {
      fsType = "tmpfs";
      device = "tmpfs";
      # neededForBoot = true;
    };
    "/rw" = {
      fsType = "tmpfs";
      device = "tmpfs";
      # neededForBoot = true;
    };
  };
  testScript = ''
    machine.wait_for_unit("multi-user.target")
    print(machine.succeed("findmnt"))
    machine.succeed("touch /overlay/foo")
    machine.succeed("test -e /rw/foo")
  '';
}
```
### Expected behavior
Test succeeds

### Additional context
Noticed while commenting #286176

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.3, NixOS, 23.11 (Tapir), 23.11-20240205-9f2ee8c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.6`
 - channels(linus): `""`
 - nixpkgs: `/var/lib/nixpkgs`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/287523
