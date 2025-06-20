From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vectorcode.chromadb: enable check phase
Date: Fri, 20 Jun 2025 10:55:17 +0000
Message-ID: <417811.c2990967871@nixpkgs.nixlore.dev>
In-Reply-To: <417811@nixpkgs.nixlore.dev>
References: <417811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417811#issuecomment-2990967871
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re https://github.com/NixOS/nixpkgs/pull/412528#discussion_r2129396116:

> TL;dr the app is fine on aarch64-linux (tests pass), but the dependencies check breaks when sandboxed (same platform).
> 
> The error logs say
> 
> ```shell
> Running phase: pythonImportsCheckPhase
> Executing pythonImportsCheckPhase
> Check whether the following modules can be imported: chromadb
> Error in cpuinfo: failed to parse the list of possible processors in /sys/devices/system/cpu/possible
> Error in cpuinfo: failed to parse the list of present processors in /sys/devices/system/cpu/present
> Error in cpuinfo: failed to parse both lists of possible and present processors
> terminate called after throwing an instance of 'onnxruntime::OnnxRuntimeException'
> ```
> 
> [microsoft/onnxruntime#10038](https://github.com/microsoft/onnxruntime/issues/10038) documents the failure. When `cpuinfo` runs, it looks for `/sys/devices/system/cpu/{possible,present}`. If these can't be read (in the sandbox, for example) `cpuinfo` returns "true" for x86 and throws an exception for arm. (see [microsoft/onnxruntime#10038 (comment)](https://github.com/microsoft/onnxruntime/issues/10038#issuecomment-2326649214), [#409264 (comment)](https://github.com/NixOS/nixpkgs/pull/409264#discussion_r2101465986), and [cmm@6747e4e](https://github.com/cmm/nixpkgs/commit/6747e4eacb413975e9e1249a271c43df070685b6))
> 
> My fix: disable `pythonImportsCheck` on `aarch64-linux` only.

I get your argument, that the `aarch64-linux` package works when used in a normal runtime environment. But it seems problematic that _any_ package that tries to import chromadb will fail while in a build sandbox.

But this effectively means the package is "broken in tests" and causes any package that uses it to also be "broken in tests". At this point should we just mark the package as broken (or `badPlatform` as @GaetanLepage originally proposed)?

The alternative is that on aarch64-linux we disable all of vectorcode's tests that'd use parts of chromadb that import onnxruntime... :sob:
