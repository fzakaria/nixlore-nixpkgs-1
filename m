From: "amgdev9" <amgdev9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-keyring: chrome not detecting it
Date: Sun, 29 Jun 2025 12:15:03 +0000
Message-ID: <420969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420969
X-GitHub-Login: amgdev9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Hi! I've setup gnome keyring on nixos using this config:

```
environment.systemPackages = with pkgs; [
     ...
     brave
     libsecret
  ];

services.gnome.gnome-keyring.enable = true;
security.pam.services.greetd.enableGnomeKeyring = true;
programs.seahorse.enable = true;
```
All working so far, including PAM, if I use seahorse the login keyring is unlocked automatically and I can get and set secrets. Tested with github cli and after login secrets are stored successfully. Also tested with `secret-tool`, all working correctly.

However for some reason brave is unable to use gnome keyring, seeing logs it tries to use kwallet (failing in the process). If I force chrome to use gnome keyring with `--password-store=gnome-libsecret`, the kwallet errors disappear and no errors are logged, but no secrets are stored in gnome keyring. Am I missing something here? Coming from arch and was able to successfully do this config

### Steps to reproduce

- Install gnome keyring, brave and seahorse with the provided config
- Reboot so the keyring unlocks on login
- Open brave (or try to use --password-store flag to force to use gnome keyring)
- Brave falls back to basic store, and no secrets are stored in gnome keyring (a Chrome Safe Storage Key entry should appear)

### Expected behaviour

A secret should be added by brave on gnome keyring on boot

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.3, NixOS, 25.05 (Warbler), 25.05.804936.a676066377a2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/dk7s608wv7jqz2q38bm6rmab35inbbwn-nixos-25.05.804936.a676066377a2/nixos`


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
GitHub: https://github.com/NixOS/nixpkgs/issues/420969
