From: "c2fc2f" <c2fc2f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdePackages.sddm: The ``autoNumlock`` configuration option does nothing
Date: Thu, 01 May 2025 09:41:30 +0000
Message-ID: <403259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403259
X-GitHub-Login: c2fc2f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

The ``autoNumlock`` option in ``kdePackages.sddm`` has no effect on the actual behavior of the NumLock key at login. Regardless of whether it is set to true or false, ``NumLock`` is not enabled or disabled automatically.

It seems that SDDM ignores this setting

### Steps to reproduce

Add ``services.displayManager.sddm.enable = true;`` and ``services.displayManager.sddm.autoNumlock = true;`` to your NixOS configuration.

### Expected behaviour

NumLock should be automatically enabled when the login screen appears, as per the ``autoNumlock = true;`` setting

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

```nix
  services.displayManager = {
    enable = true;
    sddm = {
      enable = true;
      theme = "catppuccin-mocha";
      # Don't work somehow
      autoNumlock = true;
      wayland.enable = true;
      package = pkgs.kdePackages.sddm;
    };
  };
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.25, NixOS, 25.05 (Warbler), 25.05.20250429.46e634b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/s8b6phy15mzjvx56vjdd1rdd8hr07qw5-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/403259
