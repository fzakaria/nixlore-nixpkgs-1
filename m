From: "michelealbrigo" <michelealbrigo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: webex 45.2.0.31846 fails to open SAML login window
Date: Fri, 21 Mar 2025 10:26:37 +0000
Message-ID: <391804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391804
X-GitHub-Login: michelealbrigo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Webex 45.2.0.31846 (unstable current version as of 20250321) fails to open the SAML login prompt, stopping at the "dark-themed" application window behind the initial login prompt instead of opening a system or embedded browser on the SAML corporate login page.

### Steps to reproduce

1. add webex to packages
2. launch app
3. insert corporate mail address to sign in
4. bonk head on table
5. quit from tray bar icon

### Expected behaviour

Head not bonking on table, corporate login page appearing.

### Screenshots

![Image](https://github.com/user-attachments/assets/e4f6e147-5439-4a62-82ba-5435933bcb1a)
![Image](https://github.com/user-attachments/assets/f34dae6a-e41e-4350-91ed-bfd15cda8bae)


### Relevant log output

```console

```

### Additional context

I can't really put my finger on it, but it looks like a wayland or a sandbox related issue. I've tried tweaking the .desktop file to unset the WAYLAND_DISPLAY variable, but it wasn't effective, maybe due to Webex spawining multiple processes, one of whom not getting the message about starting with XWayland.

.local/share/Webex, .local/share/WebexLauncher and .cache/Webex cleared out, not solving the issue.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.7, NixOS, 25.05 (Warbler), 25.05.20250319.a84ebe2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/1728d3jg85mkz2w2cvk6vi74i30fn6x7-source`

### Notify maintainers

@uvNikita 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/391804
