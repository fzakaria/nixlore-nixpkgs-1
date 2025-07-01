From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/activation-script: fails to correct situation where `/usr` is a symlink
Date: Tue, 01 Jul 2025 04:01:43 +0000
Message-ID: <421383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421383
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

If `/usr` (or `/usr/bin`) is, for whatever reason, a symlink into the nix store, activation is not able to correct this state, and just prints somewhat unhelpful errors until it's manually fixed.

### Steps to reproduce

```bash
sudo rm -rf /usr
sudo ln -s /run/opengl-driver /usr
sudo nixos-rebuild switch
```

### Expected behaviour

Activation should delete the symlink and replace it to achieve the declared state.

### Screenshots

_No response_

### Relevant log output

```console
chmod: changing permissions of '/usr/bin': Read-only file system
ln: failed to create symbolic link '/usr/bin/.env.tmp': Read-only file system
mv: cannot stat '/usr/bin/.env.tmp': No such file or directory
Activation script snippet 'usrbinenv' failed (1)
```

### Additional context

https://discourse.nixos.org/t/strange-warnings-errors-in-rebuilds/66280

### System metadata

$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.34, NixOS, 25.05 (Warbler), 25.05.20250625.7284e2d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/rf07lvgmjakj2mnwbd99n2bdd76sjvps-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/421383
