From: "Mag1cByt3s" <Mag1cByt3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python312Packages.wsgidav: No module named 'cheroot'
Date: Mon, 11 Nov 2024 08:07:42 +0000
Message-ID: <355155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355155
X-GitHub-Login: Mag1cByt3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The python module `cheroot` is missing from the package `python312Packages.wsgidav`. The package `python311packages.wsgidav` has the same issue.

I also received the following warning, that the module `lxml` is missing too:
```bash
09:27:43.493 - WARNING : Could not import lxml: using xml instead (up to 10% slower). Consider `pip install lxml`(see https://pypi.python.org/pypi/lxml).
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. install either the package `python312Packages.wsgidav` or `python311packages.wsgidav`
2. start the wsgidav webdav server e.g. like so: `wsgidav --host=0.0.0.0 --port=80 --root=/tmp --auth=anonymous`
3. get the error `ModuleNotFoundError: No module named 'cheroot'` and the warning `WARNING : Could not import lxml`

### Expected behavior
`wsgidav` should import the module `cheroot` without issues and start the webdav server.

### Additional context
Full example below:
```bash
❯ wsgidav --host=0.0.0.0 --port=80 --root=/tmp --auth=anonymous
Running without configuration file.
09:05:47.600 - WARNING : App wsgidav.mw.cors.Cors(None).is_disabled() returned True: skipping.
09:05:47.602 - INFO    : WsgiDAV/4.3.3 Python/3.11.10 Linux-6.6.59-x86_64-with-glibc2.40
09:05:47.602 - INFO    : Lock manager:      LockManager(LockStorageDict)
09:05:47.602 - INFO    : Property manager:  None
09:05:47.602 - INFO    : Domain controller: SimpleDomainController()
09:05:47.602 - INFO    : Registered DAV providers by route:
09:05:47.602 - INFO    :   - '/:dir_browser': FilesystemProvider for path '/nix/store/3267hh7c264ygnkjxj8igk9vi8ahd3di-python3.11-wsgidav-4.3.3/lib/python3.11/site-packages/wsgidav/dir_browser/htdocs' (Read-Only) (anonymous)
09:05:47.602 - INFO    :   - '/': FilesystemProvider for path '/tmp' (Read-Write) (anonymous)
09:05:47.602 - WARNING : Basic authentication is enabled: It is highly recommended to enable SSL.
09:05:47.602 - WARNING : Share '/' will allow anonymous write access.
09:05:47.603 - WARNING : Share '/:dir_browser' will allow anonymous write access.
09:05:47.603 - WARNING : Could not import lxml: using xml instead (up to 10% slower). Consider `pip install lxml`(see https://pypi.python.org/pypi/lxml).
09:05:47.603 - ERROR   : Could not import Cheroot (https://cheroot.cherrypy.dev/).
Traceback (most recent call last):
  File "/nix/store/3267hh7c264ygnkjxj8igk9vi8ahd3di-python3.11-wsgidav-4.3.3/lib/python3.11/site-packages/wsgidav/server/server_cli.py", line 438, in _run_cheroot
    from cheroot import server, wsgi
ModuleNotFoundError: No module named 'cheroot'
09:05:47.603 - ERROR   : Try `pip install cheroot`.
```

### Notify maintainers

@fabaff 

### Metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.59, Red Flake, rolling, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/sh0v21n9zc03b94qjj4jkkg5mbsjkpzr-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/355155
