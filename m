From: "blinry" <blinry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: magic-wormhole 0.14.0
Date: Sun, 05 May 2024 07:42:57 +0000
Message-ID: <309210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309210
X-GitHub-Login: blinry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build magic-wormhole on master

### Build log

```
error: builder for '/nix/store/8jnqy1jfbrwag1v12abndydy4rf49jp6-python3.11-magic-wormhole-0.14.0.drv' failed with exit code 1;
       last 10 log lines:
       > adding 'magic_wormhole-0.14.0.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Successfully built magic_wormhole-0.14.0-py3-none-any.whl
       > Finished creating a wheel...
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for magic_wormhole-0.14.0-py3-none-any.whl
       >   - zipstream-ng not installed
       >   - iterable-io not installed
       For full logs, run 'nix log /nix/store/8jnqy1jfbrwag1v12abndydy4rf49jp6-python3.11-magic-wormhole-0.14.0.drv'.
```

### Additional context

The two dependencies were in [this upstream commit](https://github.com/magic-wormhole/magic-wormhole/commit/c4c56e1d75a3f25246d785f3635c67a81ea0193d). I think iterable-io is not packaged in Nix yet?

### Notify maintainers

@asymmetric @mweinelt

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.7, NixOS, 24.05 (Uakari), 24.05.20240423.572af61`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/m5i890m2g4pnyflpn48d1dpzzmwp5q4p-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/309210
