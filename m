From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vectorcode: 0.6.12 -> 0.7.4
Date: Sat, 28 Jun 2025 17:55:35 +0000
Message-ID: <420770.c3015937726@nixpkgs.nixlore.dev>
In-Reply-To: <420770@nixpkgs.nixlore.dev>
References: <420770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420770#issuecomment-3015937726
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > aarch64-linux failure is a regression
> 
> Yes good catch. For some reason we run into the same annoying `onnxruntime::OnnxRuntimeException` even though `pythonImportsCheck` and `checkPhase` are disabled...
> 
> ```
> Finished executing pythonRuntimeDepsCheck
> Running phase: installPhase
> Executing pypaInstallPhase
> Successfully installed vectorcode-0.7.4-py3-none-any.whl
> Error in cpuinfo: failed to parse the list of possible processors in /sys/devices/system/cpu/possible
> Error in cpuinfo: failed to parse the list of present processors in /sys/devices/system/cpu/present
> Error in cpuinfo: failed to parse both lists of possible and present processors
> terminate called after throwing an instance of 'onnxruntime::OnnxRuntimeException'
>   what():  /build/source/include/onnxruntime/core/common/logging/logging.h:371 static const onnxruntime::logging::Logger& onnxruntime::logging::LoggingManager::DefaultLogger() Attempt to use DefaultLogger but none has been registered.
> 
> /nix/store/7ifp6nsq49mqp37646m76psrgiq1xljj-stdenv-linux/setup: line 269:    66 Aborted                 (core dumped) $out/bin/vectorcode --print-completion=bash > vectorcode.bash
> ```

Bisected to [99709a9d1e8f34fe5bb44b7b94e1d41805715910](https://github.com/Davidyz/VectorCode/commit/99709a9d1e8f34fe5bb44b7b94e1d41805715910).
