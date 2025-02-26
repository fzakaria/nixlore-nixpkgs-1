From: "Zeor-Xain" <Zeor-Xain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: surf: fail to launch [nixos/nix-shell]
Date: Wed, 26 Feb 2025 17:04:16 +0000
Message-ID: <385315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385315
X-GitHub-Login: Zeor-Xain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

#### surf browser
[nix-serach](https://search.nixos.org/packages?channel=24.11&show=surf&from=0&size=50&sort=relevance&type=packages&query=surf) | [nixpkgs](https://github.com/NixOS/nixpkgs/blob/nixos-24.11/pkgs/applications/networking/browsers/surf/default.nix#L51)

System: 24.11.713895.666e1b3f09c2 (Vicuna)
Install method: VM - vanilla ISO install
GUI: Gnome 

Can't launch in both cases:
- installed in `configuration.nix` -> `environment.systemPackages`
- nix-shell

### Steps to reproduce

#### nix-shell

Open console from Gnome on nixOS 24.11.713895.666e1b3f09c2 (Vicuna)

From [nix-search](https://search.nixos.org/packages?channel=24.11&show=surf&from=0&size=50&sort=relevance&type=packages&query=surf)
```bash
nix-shell -p surf 
surf http://www.google.com
```

#### /etc/nixos/configuration.nix
```nix
# ....
environment.systemPackages = with pkgs; [ surf ] 
# ....
```` 

### Expected behaviour

launch surf

### Screenshots

_No response_

### Relevant log output

```console
[user@nixos:~]$ surf http://www.google.com

(surf:6241): Gdk-CRITICAL **: 13:58:35.609: gdk_x11_window_get_xid: assertion 'GDK_IS_X11_WINDOW (window)' failed X Error of failed request: BadWindow (invalid Window parameter) Major opcode of failed request: 18 (X_ChangeProperty) Resource id in failed request: 0x0 Serial number of failed request: 10 Current serial number in output stream: 11
```

### Additional context

_No response_

### System metadata

- system: "x86_64-linux"
- host os: Linux 6.6.74, NixOS, 24.11 (Vicuna), 24.11.713895.666e1b3f09c2
- multi-user?: yes
- sandbox: yes
- version: nix-env (Nix) 2.24.12
- nixpkgs: /nix/var/nix/profiles/per-user/root/channels/nixos

### Notify maintainers

@joachifm 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/385315
