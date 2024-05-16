From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.chromadb
Date: Thu, 16 May 2024 00:00:53 +0000
Message-ID: <312068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312068
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `python3Packages.chromadb` on aarch64-linux (tested on Oracle Cloud, EC2, and hydra.nixos.org)

### Build log

https://hydra.nixos.org/build/259926073/nixlog/1/tail

```
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: chromadb
Error in cpuinfo: failed to parse the list of possible processors in /sys/devices/system/cpu/possible
Error in cpuinfo: failed to parse the list of present processors in /sys/devices/system/cpu/present
Error in cpuinfo: failed to parse both lists of possible and present processors
terminate called after throwing an instance of 'onnxruntime::OnnxRuntimeException'
  what():  /build/source/include/onnxruntime/core/common/logging/logging.h:294 static const onnxruntime::logging::Logger& onnxruntime::logging::LoggingManager::DefaultLogger() Attempt to use DefaultLogger but none has been registered.

/nix/store/gxnz43gxk3bmkpcirs1h42paa7pvrfa4-python-imports-check-hook.sh/nix-support/setup-hook: line 10:  1127 Aborted                 (core dumped) /nix/store/4x92cw7ahfrydbkvy2046y1ajh5h96wv-python3-3.12.3/bin/python3.12 -c 'import os; import importlib; list(map(lambda mod: importlib.import_module(mod), os.environ["pythonImportsCheck"].split()))'
```

### Additional context

First reported [here](https://github.com/NixOS/nixpkgs/pull/310557#issuecomment-2104605586).

### Notify maintainers

@fabaff

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/312068
