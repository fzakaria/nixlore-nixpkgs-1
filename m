From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/ananicy: impossible to use ananicy-cpp with bpf enabled on hardened kernel
Date: Mon, 02 Dec 2024 03:13:06 +0000
Message-ID: <360957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360957
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

In #331722 ananicy module overrides ananicy-cpp package to set `withBpf = false` on hardened kernel. This makes it impossible to use ananicy module with ananicy-cpp package with `withBpf = true`.

I have this configuration that worked perfectly fine before the mentioned PR:
```nix
  fileSystems."/sys/kernel/tracing" = {
    device = "tracefs";
    fsType = "tracefs";
  };
  services.ananicy = {
    enable = true;
    package = pkgs.ananicy-cpp;
  };
```
This configuration still works with #331722, the difference is that ananicy-cpp is being compiled without bpf support. This removes some features of the package.

It should be possible to overwrite `withBpf` options to `true` on hardened kernel. One viable solution is to add `withBpf` as service option, thus making such a configuration possible:
```nix
  fileSystems."/sys/kernel/tracing" = {
    device = "tracefs";
    fsType = "tracefs";
  };
  services.ananicy = {
    enable = true;
    package = pkgs.ananicy-cpp;
    withBpf = true;
  };
```
We could add the workaround and/or link to https://github.com/NixOS/nixpkgs/issues/327382 in the description of this service option too.

## Notify maintainers

@Artturin @JohnRTitor

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/360957
