From: "uosis" <uosis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Insecure PAM session kernel keyring setup after graphical login
Date: Thu, 01 Aug 2024 03:59:20 +0000
Message-ID: <331444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331444
X-GitHub-Login: uosis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

After logging in using lightdm, root kernel keyring is linked to session keyring:
```sh
> keyctl show
Session Keyring
 186733589 --alswrv      0     0  keyring: _ses
 915902948 ---lswrv      0 65534   \_ keyring: _uid.0
 885867056 ----s-rv      0     0   \_ user: invocation_id
```
This gives logged in user access to root keyring, which, besides not following behavior [recommended by kernel manual](https://man7.org/linux/man-pages/man7/keyrings.7.html#:~:text=A%20link%20to%20the%20user%20keyring%20is%20placed%20in%20a%20new%20session%0A%20%20%20%20%20%20%20%20%20%20%20%20%20%20keyring%20by%20pam_keyinit(8)%20when%20a%20new%20login%20session%20is%0A%20%20%20%20%20%20%20%20%20%20%20%20%20%20initiated.), does not seem great for security.

### Steps To Reproduce

Login using display manager.

### Expected behavior

Logged in user's keyring [should be linked to session keyring](https://man7.org/linux/man-pages/man7/keyrings.7.html#:~:text=A%20link%20to%20the%20user%20keyring%20is%20placed%20in%20a%20new%20session%0A%20%20%20%20%20%20%20%20%20%20%20%20%20%20keyring%20by%20pam_keyinit(8)%20when%20a%20new%20login%20session%20is%0A%20%20%20%20%20%20%20%20%20%20%20%20%20%20initiated.), and root keyring should not be linked.

### Additional context

This appears to be due to incorrect usage of [pam_keyinit](https://man7.org/linux/man-pages/man8/pam_keyinit.8.html) PAM module. The module is only invoked [here](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/display-managers/lightdm.nix#L292) from `lightdm-greeter` PAM service, which only handles login screen, so the module invocation accomplishes nothing there. Other display managers seem to have the same setup.

Since the PAM module does nothing, session keyring is inherited from `display-manager` systemd service as verified by comparing `invocation_id` values. The systemd service links root keyring into session's keyring due to [this KeyringMode](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/display-managers/lightdm.nix#L254) setting, which seems wrong despite the comment.

In my opinion, without knowing all implications, the following two changes would be needed to fix this:

1. Move `pam_keyinit` invocation to `lightdm` PAM service (and corresponding service for other DMs) so it creates session keyring as kernel documentation recommends.
2. Remove `KeyringMode` parameter from systemd service so it defaults to private and does not leak root's keyring.

### Notify maintainers

@worldofpeace @hedning @outergod @disassembler

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.36, NixOS, 24.11 (Vicuna), 24.11.20240703.9f4128e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - nixpkgs: `/etc/nixos/inputs/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/331444
