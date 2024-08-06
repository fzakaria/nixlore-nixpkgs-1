From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: allow specifying duplicate additionalUpstreamSystemUnits
Date: Tue, 06 Aug 2024 18:21:43 +0000
Message-ID: <332782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332782
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When two or more modules specify "systemd.additionalUpstreamSystemUnits" with the same filename, this leads to a build failure as such:

```text
ln: failed to create symbolic link '/nix/store/bggv89r27n2sbgvw4xgpmgyqyw79zwk3-system-units/systemd-udev-trigger.service': File exists
```

### Steps To Reproduce

```nix
(lib.nixosSystem {
  system = "x86_64-linux";
  modules = [
    ({modulesPath, ... }: { imports = [ "${modulesPath}/virtualisation/lxc-container.nix" ]; })
    { systemd.additionalUpstreamSystemUnits = [ "systemd-udev-trigger.service" ]; }
  ];
}).config.system.build.toplevel
```

### Expected behavior
If the same file, which is only specified by filename, was supposed to be copied over by two modules, then the solution is clearly to copy it once, fulfilling requirements of both modules.

### Additional context
My current workaround:

```nix
options.systemd.additionalUpstreamSystemUnits = lib.mkOption { apply = lib.lists.unique; };
```

### Notify maintainers

- @NixOS/systemd

### Metadata

```console
% nix run nixpkgs#nix-info -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.39, NixOS, 24.05 (Uakari), 24.05pre-git`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.90.0`
 - nixpkgs: `not found`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/332782
