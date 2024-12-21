From: "slopsec" <slopsec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Authenticator: Secret Service Error
Date: Sat, 21 Dec 2024 21:33:13 +0000
Message-ID: <367219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367219
X-GitHub-Login: slopsec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Authenticator will return a secret service error on KDE Plasma when launched unless kwallet has already prompted you to input your password for another piece of software accessing kwallet. I.E Brave. Likewise, with gnome-keyring installed on a desktop environment outside of GNOME you'll receive the same error. There doesn't appear to be any straight forward way to setup gnome-keyring to act as the secret service outside of GNOME resulting in the following error.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Launch authenticator on KDE Plasma without using any other software that accesses Kwallet.
2. Close authenticator then launch another piece of software that does access Kwallet.
3. When authenticated, relaunch authenticator and you'll have the intended functionality.

## Expected behavior

1. Launching authenticator on KDE Plasma should require that Kwallet is accessed for managing secrets. After inputting your password, the authenticator application should launch and provide the intended functionality without further issue.
2. Provided that gnome-keyring is correctly configured with `services.gnome.gnome-keyring.enable = true;`, then it should prompt you to input your password and then provide access to authenticator with the intended functionality without further issue.

## Screenshots

![sse](https://github.com/user-attachments/assets/21ad17cf-a63f-48f1-a67a-70ee88ab3f15)

## Additional context

I haven't tried using gnome-keyring on another desktop environment yet to see whether this can resolve issue, but thought that it might be worth mentioning. One contributor mentioned a while back that there might have been issues with dbus which I thought may be helpful to mention.

**__Edit:__** I have since used both `services.gnome.gnome-keyring.enable = true;` and `security.pam.services.<name>.enableGnomeKeyring = true;` on a non-GNOME desktop and the prompt to setup a password has yet to happen.

## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.12-valve7, NixOS, 25.05 (Warbler), 25.05.20241217.d3c42f1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/6zgbbqlr7nnfxpzkyj7fsl4fpg89jbw0-source`
```
## Notify maintainers
@bobby285271 <rjl931189261@126.com>
@hedning <torhedinbronner@gmail.com>
@jtojnar <jtojnar@gmail.com>
@dasj19 <daniel@serbanescu.dk>

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/367219
