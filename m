From: "agersant" <agersant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: marwaita-icons
Date: Sat, 01 Mar 2025 21:22:28 +0000
Message-ID: <386219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386219
X-GitHub-Login: agersant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Not sure what steps I need to provide here. I have been using this package as part of my system configuration and it fails to build after I run `nix flake update`. Thanks in advance for helping 🙏.
 
1. Clone https://github.com/agersant/dotfiles
2. `nix flake update`
3. `nixos-rebuild build --flake .`

The relevant config snippet is:

```
gtk.iconTheme = {
  package = pkgs.marwaita-icons;
  name = "Marwaita-Dark";
};
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/290758918

### Relevant log output

```console
Running phase: qtPreHook
Error: this derivation depends on qtbase, but no wrapping behavior was specified.
  - If this is a graphical application, add wrapQtAppsHook to nativeBuildInputs
  - If this is a CLI application, add wrapQtAppsNoGuiHook to nativeBuildInputs
  - If this is a library or you need custom wrapping logic, set dontWrapQtApps = true
```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.11, NixOS, 25.05 (Warbler), 25.05.20250201.3a22805`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/hjb1rqv2mfs5ny47amj2gsc8xk05x5g6-source`
```

### Notify maintainers

@romildo 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/386219
