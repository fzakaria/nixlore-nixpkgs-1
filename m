From: "pillowtrucker" <pillowtrucker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: firefox (-devedition) with ca-derivations and contentAddressedByDefault
Date: Wed, 20 Mar 2024 10:11:42 +0000
Message-ID: <297423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297423
X-GitHub-Login: pillowtrucker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:

1. nixpkgs.config.contentAddressedByDefault = true;
2. programs.firefox.package = pkgs.wrapFirefox pkgs.firefox-devedition-unwrapped {};
3. try to build

### Build log

```
error: derivation contains an illegal reference specifier '/1bvljsyksz1ppvcn25gs1jbdbb0qp0a3j65js5vhc7hmd22pwp1a
```

### Additional context
I also have march/mtune set and can't/won't use firefox-bin
```nix
  nixpkgs.hostPlatform = {
    gcc.arch = "znver3";
    gcc.tune = "znver3";
    system = "x86_64-linux";
  };
```

### Notify maintainers
@jopejoe1 @mweinelt @lovesegfault 


---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/297423
