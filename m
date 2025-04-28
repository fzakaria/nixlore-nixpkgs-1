From: "llego" <llego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.pkgs.silero-vad on aarch64-linux
Date: Mon, 28 Apr 2025 15:58:44 +0000
Message-ID: <393505.c2835734918@nixpkgs.nixlore.dev>
In-Reply-To: <393505@nixpkgs.nixlore.dev>
References: <393505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393505#issuecomment-2835734918
X-GitHub-Login: llego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that the root cause is in pysilero-vad: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/pysilero-vad/default.nix

@mweinelt 

```
pysilero-vad> /nix/store/xf23bk690zss3sr6dsyry1x9pld0s72x-python-imports-check-hook.sh/nix-support/setup-hook: line 6:   159 Aborted                 (core dumped) ( cd "$pythonImportsCheckOutput" && /nix/store/gba4sjld7v3nm5v89w2yl1fvb2z9hpg0-python3-3.12.8/bin/python3.12 -c 'import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))' ${pythonImportsCheck[*]} )
error: builder for '/nix/store/wcz3w7bnnj67g9w5bjhm9w55a20fqskq-python3.12-pysilero-vad-2.0.0.drv' failed with exit code 134;
       last 25 log lines:
       > Finished executing pythonOutputDistPhase
       > Running phase: fixupPhase
       > shrinking RPATHs of ELF executables and libraries in /nix/store/633yml5nzjdvfmhvcapy5qwdcp4c1h0b-python3.12-pysilero-vad-2.0.0
       > checking for references to /build/ in /nix/store/633yml5nzjdvfmhvcapy5qwdcp4c1h0b-python3.12-pysilero-vad-2.0.0...
       > patching script interpreter paths in /nix/store/633yml5nzjdvfmhvcapy5qwdcp4c1h0b-python3.12-pysilero-vad-2.0.0
       > stripping (with command strip and flags -S -p) in  /nix/store/633yml5nzjdvfmhvcapy5qwdcp4c1h0b-python3.12-pysilero-vad-2.0.0/lib
       > shrinking RPATHs of ELF executables and libraries in /nix/store/jdl0nn4d1rcnyzcgsrd21qhsz3qp1dmd-python3.12-pysilero-vad-2.0.0-dist
       > checking for references to /build/ in /nix/store/jdl0nn4d1rcnyzcgsrd21qhsz3qp1dmd-python3.12-pysilero-vad-2.0.0-dist...
       > patching script interpreter paths in /nix/store/jdl0nn4d1rcnyzcgsrd21qhsz3qp1dmd-python3.12-pysilero-vad-2.0.0-dist
       > Executing pythonRemoveTestsDir
       > Finished executing pythonRemoveTestsDir
       > Running phase: installCheckPhase
       > no Makefile or custom installCheckPhase, doing nothing
       > Running phase: pythonCatchConflictsPhase
       > Running phase: pythonRemoveBinBytecodePhase
       > Running phase: pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Check whether the following modules can be imported: pysilero_vad
       > Error in cpuinfo: failed to parse the list of possible processors in /sys/devices/system/cpu/possible
       > Error in cpuinfo: failed to parse the list of present processors in /sys/devices/system/cpu/present
       > Error in cpuinfo: failed to parse both lists of possible and present processors
       > terminate called after throwing an instance of 'onnxruntime::OnnxRuntimeException'
       >   what():  /build/source/include/onnxruntime/core/common/logging/logging.h:320 static const onnxruntime::logging::Logger& onnxruntime::logging::LoggingManager::DefaultLogger() Attempt to use DefaultLogger but none has been registered.
       >
       > /nix/store/xf23bk690zss3sr6dsyry1x9pld0s72x-python-imports-check-hook.sh/nix-support/setup-hook: line 6:   159 Aborted                 (core dumped) ( cd "$pythonImportsCheckOutput" && /nix/store/gba4sjld7v3nm5v89w2yl1fvb2z9hpg0-python3-3.12.8/bin/python3.12 -c 'import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))' ${pythonImportsCheck[*]} )
       For full logs, run 'nix log /nix/store/wcz3w7bnnj67g9w5bjhm9w55a20fqskq-python3.12-pysilero-vad-2.0.0.drv'.
error: 1 dependencies of derivation '/nix/store/xbj3vzw5znz4djigqda0v6n4bshcqyjl-wyoming-satellite-1.2.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/y38wzsmma4jlb3i69436w1xfas0xsjdc-unit-script-wyoming-satellite-start.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wqklrl9glzjjc47rrcsbkd2dv06mfi8f-unit-wyoming-satellite.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qdaaqjwhgc140pn9az4i0hkk16qpjmzc-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/q7h6phglb55420dzyzlcbqsn47asnkmr-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/x3scs8zll55ra71nk8zr50njj5mc8mm3-nixos-system-rpi5-24.11.20250424.5630cf1.drv' failed to build

```
