From: "pillowtrucker" <pillowtrucker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/sddm: sddm fails to launch when built with ca-derivations
Date: Thu, 12 Jun 2025 17:05:33 +0000
Message-ID: <416198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416198
X-GitHub-Login: pillowtrucker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

the default setup (or any setup) of sddm with wayland and ca-derivations results in a crash because it can't spawn some child process.

### Steps to reproduce

set the following in the config:
``` 
services.desktopManager.plasma6.enable = true;
services.displayManager.sddm.enable = true;
services.displayManager.sddm.enable = true;
```

### Expected behaviour

the display manager should start

### Screenshots

_No response_

### Relevant log output

```console
Jun 07 15:29:30 JustinMohnsIPod sddm[1474]: Logind interface found
Jun 07 15:29:30 JustinMohnsIPod sddm[1474]: Adding new display...
Jun 07 15:29:30 JustinMohnsIPod sddm[1474]: Loaded empty theme configuration
Jun 07 15:29:30 JustinMohnsIPod sddm[1474]: Using VT 7
Jun 07 15:29:30 JustinMohnsIPod sddm[1474]: Display server started.
Jun 07 15:29:30 JustinMohnsIPod sddm[1474]: Socket server starting...
Jun 07 15:29:30 JustinMohnsIPod sddm[1474]: Socket server started.
Jun 07 15:29:30 JustinMohnsIPod sddm[1474]: Loading theme configuration from "/run/current-system/sw/share/sddm/themes/breeze/theme.conf"
Jun 07 15:29:30 JustinMohnsIPod sddm[1474]: Greeter starting...
Jun 07 15:29:30 JustinMohnsIPod sddm[1474]: Error from greeter session: "Child process set up failed: execve: No such file or directory"
```

### Additional context

The only other reference to this problem I see is https://discourse.nixos.org/t/content-addressed-nix-call-for-testers/12881/75?page=4 where the guy just gave up since his latest nixos config uses xorg

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.31-xanmod1, NixOS, 25.11 (Xantusia), 25.11.20250605.7d4fcb1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.20.3`
 - channels(root): `""`
 - nixpkgs: `/nix/store/kpmswx4hdy5nh9015k81n8hanrjgksdc-source`

### Notify maintainers

     @abbradar 
      @ttuegel 
      @K900 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/416198
