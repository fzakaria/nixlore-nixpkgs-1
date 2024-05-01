From: "heyzec" <heyzec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `programs.hyprland.envVars.enable` breaks SDDM and X11 sessions
Date: Wed, 01 May 2024 14:01:42 +0000
Message-ID: <308287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308287
X-GitHub-Login: heyzec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

In https://github.com/NixOS/nixpkgs/pull/307155, XDG_SESSION_TYPE is now set to wayland by default for Hyprland users. However, SDDM will crash when this env var is set.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable SDDM with `displayManager.sddm.enable`
2.  Set `XDG_SESSION_TYPE = "wayland"` under `environment.sessionVariables`
3. Reboot. SDDM greet will never show, and the screen will be black.

These two lines can be seen in journalctl, and they are not present for boots from older generations.
```
May 01 19:21:41 nixie sddm[1307]: Auth: sddm-helper exited with 11
May 01 19:21:41 nixie sddm[1307]: Greeter stopped. SDDM::Auth::HelperExitStatus(11)
```
### Expected behavior
SDDM does not crash.

### Notify maintainers

@Mic92

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.28, NixOS, 24.05 (Uakari), 24.05.20240427.58a1abd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/801l7gvdz7yaibhjsxqx82sc7zkakjbq-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/308287
