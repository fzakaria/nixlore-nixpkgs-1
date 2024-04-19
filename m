From: "9R" <9R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: home-assistant component openweathermap fails to set up
Date: Fri, 19 Apr 2024 06:46:36 +0000
Message-ID: <305243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305243
X-GitHub-Login: 9R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

The `home-assistant` integration `openweathermap` seem to require the missing python module `pkg_resources` and currently fails with this error message:
```
ERROR (MainThread) [homeassistant.setup] Setup failed for 'openweathermap': Unable to import component: No module named 'pkg_resources'
```
`pkg_resources` is provided by python `setuptools`.

Adding `setuptools` to `openweathermap` in the `component-packeges`.

Maybe this missing dependency could be resolved in pyowm as well. I would appreciate some input from somebody with more experience.

### Steps To Reproduce
Steps to reproduce the behavior:
1. install home-assistant with openweathermap component

### Expected behavior
No Error message and working openweathermap component

### Notify maintainers

@fabaff
@mweinelt

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.26, NixOS, 24.05 (Uakari), 24.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/305243
