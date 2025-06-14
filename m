From: "starr-dusT" <starr-dusT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mutter: gdctl missing from PATH, but binary is in nix store
Date: Sat, 14 Jun 2025 23:43:39 +0000
Message-ID: <416824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416824
X-GitHub-Login: starr-dusT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I would like to use `gdctl` to control monitors connect to Gnome with the commandline. It was introduced in Gnome 48, but seems like the derivation maybe doesn't expose it to the user? It isn't available as command "in PATH", but exist in the nix store. Not knowledgeable enough about nix packaging to diagnose the issue. Thanks for the help and great work!

### Steps to reproduce

1. Enabled Gnome desktop with:

```
services = {
  displayManager.gdm = {
    enable = true; 
    wayland = true;
  };
  desktopManager.gnome.enable = true;
};
```

2. Attempt to run `gdctl` from commandline:
```
$ gdctl
gdctl: command not found
```

3. However the `gdctl` binary is in the nix store: 
```
$ ls /nix/store/vyy44qr75xi0h4in06hfrd9cvyqd2q5y-mutter-48.2/bin
gdctl  mutter
```

### Expected behaviour

`gdctl` is exposed to the user to configure monitors.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.32, NixOS, 25.11 (Xantusia), 25.11.20250607.3e3afe5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(tstarr): `""`
 - nixpkgs: `/nix/store/syvnmj3hhckkbncm94kfkbl76qsdqqj3-source`

### Notify maintainers

@K900 @jtojnar @uninsane 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/416824
