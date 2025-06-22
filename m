From: "Wieke" <Wieke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/virtualisation: Writable bindMounts on nixos-containers using user namespacing are not writable.
Date: Sun, 22 Jun 2025 14:41:02 +0000
Message-ID: <419007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419007
X-GitHub-Login: Wieke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

When you configure a bindMount on a nixos-container that is using user namespacing it will not be writable even if isReadOnly is set to false. The underlying cause seems to be that no `idmap` option is added to the binding, which results in the uids/gids falling outside of the range of the container.

### Steps to reproduce

Set up a nixos-container with user namespacing, a writable bindmount and a hostPath owned by root on the host:

```nix
containers.test = {
  autoStart = true;
  privateUsers = "pick";
  bindMounts = {
    "/storage" = {
      hostPath = "/storage/containers/test";
      isReadOnly = false;
    };
  };
  config = { lib, ... }: {
    system.stateVersion = "25.05";
  };
};
```

The `/storage` mount will be owned by `nobody:nobody` rather than the root of the container and the bindMount is not writable.

### Additional context

There appears to be functionality that applies the idmap bindMount option to the bindMounts that aren't defined by the user (see $NIX_BIND_OPT in nixos-containers.nix).

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.30, NixOS, 25.05 (Warbler), 25.05.20250622.22dd8e4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/5ygkrappnj3xs913c1r3np3wai53f7fa-source`

### Notify maintainers

Can't find a meta.maintainers attribute in nixos-containers. But @jbgi implemented privateUsers and @JohnRTitor last contributed to nixos-containers.

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/419007
