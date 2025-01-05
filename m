From: "neilg" <neilg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firewalld fails to start: ImportError: cannot import name GLib, introspection typelib not found
Date: Sun, 05 Jan 2025 13:16:12 +0000
Message-ID: <371129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371129
X-GitHub-Login: neilg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Firewalld fails to start: ImportError: cannot import name GLib, introspection typelib not found

firewalld is installed on Nixos 24.11. `sudo firewalld --nofork` results in an error, and firewalld fails to start.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Install firewalld on 24.11
```
    environment.systemPackages = [
      firewalld
    ];
```
2. Run firewalld from the command line: `sudo firewalld --nofork`
3. See the error:
```
Traceback (most recent call last):
  File "/nix/store/bmil871xjs1hkj8ayk41h3jd4mqai5r6-firewalld-2.2.3/bin/.firewalld-wrapped", line 294, in <module>
    main()
  File "/nix/store/bmil871xjs1hkj8ayk41h3jd4mqai5r6-firewalld-2.2.3/bin/.firewalld-wrapped", line 288, in main
    startup(args)
  File "/nix/store/bmil871xjs1hkj8ayk41h3jd4mqai5r6-firewalld-2.2.3/bin/.firewalld-wrapped", line 238, in startup
    from firewall.server import server
  File "/nix/store/bmil871xjs1hkj8ayk41h3jd4mqai5r6-firewalld-2.2.3/lib/python3.12/site-packages/firewall/server/server.py", line 17, in <module>
    from gi.repository import GLib
  File "/nix/store/piwr3v0gpa5cyssj2m013np1w5njbcww-python3-3.12.7-env/lib/python3.12/site-packages/gi/importer.py", line 133, in create_module
    raise ImportError('cannot import name %s, '
ImportError: cannot import name GLib, introspection typelib not found
```
## Expected behavior
Firewalld starts.

## Screenshots
n/a

## Additional context
n/a

## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.8, NixOS, 24.11 (Vicuna), 24.11.20250103.d29ab98`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/etc/nixpkgs`
```
## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371129
