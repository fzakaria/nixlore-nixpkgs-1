From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/multipath: etc_prefix not configured correctly
Date: Tue, 25 Feb 2025 13:42:02 +0000
Message-ID: <385022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385022
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

The multipath module uses the package with the default `etc_prefix` build option. This means the module will fail to start the service when activated on an empty system because it tries to write into the nix store, relative to the build dir (`{nix path}/etc/multipath`).

This should be fixed either with the module or the package. A temporary fix is to use a package override, to let the module use `/etc/multipath`:

```nix
  # the fibrechannel cards are setup in a multipath config, we run ZFS on top so some adjustement is required
  services.multipath = {
    enable = true;
    package = pkgs.multipath-tools.overrideAttrs (
      _finalAttrs: previousAttrs: {
        # multipathd wants to write it's binding into $(prefix)/etc
        # the nixpkgs package sets $(prefix)=$out, which leads to the daemon trying to write into the store
        # this adjustement makes it write to /etc/multipath.d at runtime
        makeFlags = previousAttrs.makeFlags ++ [ "etc_prefix=/" ];
      }
    );
  };
```

### Steps to reproduce

Set `services.multipath.enable = true;` on a system with eligible hardware, it will try to write bindings etc. to the nix store. I only tested (or rather can test) with FibreChannel cards.

### Expected behaviour

Write to `/etc` or a similiar directory.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.13, NixOS, 24.11 (Vicuna), 24.11.20250224.3133e42`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `not found`

### Notify maintainers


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
GitHub: https://github.com/NixOS/nixpkgs/issues/385022
