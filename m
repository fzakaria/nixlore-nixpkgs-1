From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python311Packages.dash-bootstrap-components and python311Packages.dash-bootstrap-components do not work due to circular import
Date: Mon, 08 Jul 2024 20:08:04 +0000
Message-ID: <325633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325633
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
nix-shell -p 'python311Packages.dash-bootstrap-components'
python3 -c 'import dash_bootstrap_components as dbc'

Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "/nix/store/pj3ilc84yp90s0v7rlndjwxzigngiqmq-python3.11-dash-bootstrap-components-1.6.0/lib/python3.11/site-packages/dash_bootstrap_components/__init__.py", line 5, in <module>
    from dash_bootstrap_components import _components, icons, themes
ImportError: cannot import name '_components' from partially initialized module 'dash_bootstrap_components' (most likely due to a circular import) (/nix/store/pj3ilc84yp90s0v7rlndjwxzigngiqmq-python3.11-dash-bootstrap-components-1.6.0/lib/python3.11/site-packages/dash_bootstrap_components/__init__.py)
```
### Expected behavior

Importing as recommended in the docs should work.

### Additional context

The circular import was notificed by the expression author:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/dash-bootstrap-components/default.nix#L31,L32

### Notify maintainers

@fabaff

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 5.15.0-101-generic, Ubuntu, 22.04.3 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/mnt/data/home/HammillC/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/325633
