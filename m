From: "h33p" <h33p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/zram: Changing zramSwap.memoryPercent does not reload the swap device.
Date: Sat, 24 May 2025 18:17:17 +0000
Message-ID: <410597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410597
X-GitHub-Login: h33p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Previous Stable (24.11)

### Describe the bug

After changing memoryPercent, the `dev-zram0.swap` device is not reloaded, meaning the zram keeps providing the old amount of space.

### Steps to reproduce

```nix
zramSwap = {
    enable = true;
    memoryPercent = 20;
};
```

Run nixos-rebuild. Check the amount of swap with `free -h`. Then change it to:

```nix
zramSwap = {
    enable = true;
    memoryPercent = 50;
};
```

Run nixos-rebuild. Then check the swap amount with `free -h`, and notice that it didn't change.

### Expected behaviour

`dev-zram0.swap` should be restarted when the zram systemd generator is modified.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.89, NixOS, 24.11 (Vicuna), 24.11.20250511.a39ed32`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - nixpkgs: `/nix/store/sz6hhgiffszv5v700si1857l4ssd4w5b-source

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
GitHub: https://github.com/NixOS/nixpkgs/issues/410597
