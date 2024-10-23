From: "gnull" <gnull@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3.12-insightface
Date: Wed, 23 Oct 2024 21:39:14 +0000
Message-ID: <350797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350797
X-GitHub-Login: gnull
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Run `NIXPKGS_ALLOW_BROKEN=1 nix shell --impure nixpkgs#python312Packages.insightface` on an aarch64-linux.

### Build log

```console
$ NIXPKGS_ALLOW_BROKEN=1 nix shell --impure nixpkgs#python312Packages.insightface
error: builder for '/nix/store/q7zmjj8m2x323m325337fp2552an4dka-python3.12-insightface-0.7.3.drv' failed with exit code 134;
       last 10 log lines:
       > Running phase: pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Check whether the following modules can be imported: insightface insightface.app insightface.data
       > Error in cpuinfo: failed to parse the list of possible processors in /sys/devices/system/cpu/possible
       > Error in cpuinfo: failed to parse the list of present processors in /sys/devices/system/cpu/present
       > Error in cpuinfo: failed to parse both lists of possible and present processors
       > terminate called after throwing an instance of 'onnxruntime::OnnxRuntimeException'
       >   what():  /build/source/include/onnxruntime/core/common/logging/logging.h:320 static const onnxruntime::logging::Logger& onnxruntime::logging::LoggingManager::DefaultLogger() Attempt to use DefaultLogger but none has been registered.
       >
       > /nix/store/77glkjwd47ch6hc72i1xqnv9278gsqy2-python-imports-check-hook.sh/nix-support/setup-hook: line 15:   401 Aborted                 (core dumped) /nix/store/pv8p76ihrnqf81xan9qnv53ks84wmp07-python3-3.12.6/bin/python3.12 -c 'import os; import importlib; list(map(lambda mod: importlib.import_module(mod), os.environ["pythonImportsCheck"].split()))'
       For full logs, run 'nix log /nix/store/q7zmjj8m2x323m325337fp2552an4dka-python3.12-insightface-0.7.3.drv'.
```

[nix log output](https://gist.github.com/gnull/c9032cfa803fa01599d22876875ba3bf)

### Additional context

I could not reproduce this issue on x86_64. There, the build went with no errors.

I tested it on two different arm boards, both gave the same error.

May be related to https://github.com/NixOS/nixpkgs/issues/349896.

### Notify maintainers

@oddlama 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.1.43, NixOS, 23.11 (Tapir), 23.11.20240301.79baff8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11, nixos-24.05-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/350797
