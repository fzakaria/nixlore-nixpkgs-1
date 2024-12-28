From: "ryanseipp" <ryanseipp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: Linux netkit driver
Date: Sat, 28 Dec 2024 20:22:24 +0000
Message-ID: <368918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368918
X-GitHub-Login: ryanseipp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Project description

An eBPF programmable networking device, merged into Linux 6.7, enabled by `CONFIG_NETKIT=y`. Here's an [article by LWN.net](https://lwn.net/Articles/949960/) describing its functionality. It's used by the Cilium CNI for Kubernetes as an optional optimization. The following NixOS config can be used to enable it, but it would be nice to have this OOTB.

```nix
  boot.kernelPatches = [
    {
      name = "netkit-config";
      patch = null;
      extraStructuredConfig = {
        NETKIT = lib.kernel.yes;
      };
    }
  ];
```

## Metadata

* homepage URL: https://github.com/torvalds/linux/tree/master
* source URL: https://github.com/torvalds/linux/blob/master/include/net/netkit.h
* license: GPL-2.0
* platforms: linux

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368918
