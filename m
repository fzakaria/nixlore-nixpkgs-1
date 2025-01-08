From: "michelealbrigo" <michelealbrigo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GTG / Getting Things Gnome - does not start (Python: No module named 'imp')
Date: Wed, 08 Jan 2025 11:31:57 +0000
Message-ID: <372104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372104
X-GitHub-Login: michelealbrigo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

GTG does not start

## Steps To Reproduce

Steps to reproduce the behavior:

1. add gtg from unstable
2. launch it (from terminal)

## Expected behavior

GTG starting

## Additional context

Might be similar to #354166 (comes up searching for the final Python error, maybe Python version change breaking some stuff?)

Error message:
```
Traceback (most recent call last):
  File "/nix/store/p17ng6ajzr60cldyd7by30n6jvqk3l9p-gtg-0.6/bin/..gtg-wrapped-wrapped", line 87, in <module>
    from GTG.gtk.application import Application
  File "/nix/store/p17ng6ajzr60cldyd7by30n6jvqk3l9p-gtg-0.6/lib/python3.12/site-packages/GTG/gtk/application.py", line 30, in <module>
    from GTG.gtk.editor.editor import TaskEditor
  File "/nix/store/p17ng6ajzr60cldyd7by30n6jvqk3l9p-gtg-0.6/lib/python3.12/site-packages/GTG/gtk/editor/editor.py", line 36, in <module>
    from GTG.core.plugins.engine import PluginEngine
  File "/nix/store/p17ng6ajzr60cldyd7by30n6jvqk3l9p-gtg-0.6/lib/python3.12/site-packages/GTG/core/plugins/engine.py", line 18, in <module>
    import imp
ModuleNotFoundError: No module named 'imp'
```
## Metadata
```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.8, NixOS, 25.05 (Warbler), 25.05beta733374.8f3e1f807051`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
## Notify maintainers

@oyren

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/372104
