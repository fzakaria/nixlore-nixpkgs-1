From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/calibre-web: broken with `packaging<24,>=21 not satisfied by version 24.0`
Date: Tue, 09 Apr 2024 12:59:09 +0000
Message-ID: <302829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302829
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The nixos module `services.calibre-web` is not working.

### Steps To Reproduce

1. Use config
```nix
    services.calibre-web = {
      enable = true;
      options = {
        calibreLibrary = "/some/path";
      };
    };
```
Result:
```
error: builder for '/nix/store/zd9jwfszimkf68y0mddvfmrdwlm7yrar-python3.11-limits-3.9.0.drv' failed with exit code 1;
       last 10 log lines:
       > adding 'limits-3.9.0.dist-info/top_level.txt'
       > adding 'limits-3.9.0.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Successfully built limits-3.9.0-py3-none-any.whl
       > Finished creating a wheel...
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for limits-3.9.0-py3-none-any.whl
       >   - packaging<24,>=21 not satisfied by version 24.0
       For full logs, run 'nix log /nix/store/zd9jwfszimkf68y0mddvfmrdwlm7yrar-python3.11-limits-3.9.0.drv'.
error: 1 dependencies of derivation '/nix/store/k58dhfby0280gkpgi3967060r3ph9sgq-python3.11-flask-limiter-3.5.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/w4p7xjppx0f227b25mssx6r2n4qf910j-calibre-web-0.6.21.drv' failed to build
error: 1 dependencies of derivation '/nix/store/saxrws3vr9lp3s1nil1bvyzkp2r9qq7v-unit-calibre-web.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/y3fynnzkisa4bzx284fb46b8a18apcl2-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/avzrbh61fsrsqlrargghpf3y7qk9czaz-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xqfy2hqwl913dg2m24lxx8vfx4kl0qhq-nixos-system-dewey-24.05.20240403.fd281bd.drv' failed to build
```
### Expected behavior

It should work

### Notify maintainers

@pborzenkov

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.12, NixOS, 24.05 (Uakari), 24.05.20240403.fd281bd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/n2g5cqwv8qf5p6vjxny6pg3blbdij12k-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/302829
