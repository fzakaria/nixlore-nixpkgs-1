From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.txtai: 7.3.0 -> 7.4.0 plus fixes
Date: Thu, 10 Oct 2024 16:32:15 +0000
Message-ID: <347622.rc1795769105@nixpkgs.nixlore.dev>
In-Reply-To: <347622.rc1794685096@nixpkgs.nixlore.dev>
References: <347622@nixpkgs.nixlore.dev> <347622.rc1794685096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347622#discussion_r1795769105
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/txtai/default.nix b/pkgs/development/python-modules/txtai/default.nix
> @@ -176,23 +190,49 @@ buildPythonPackage {
> [...]
> -
> -  # some tests hang forever
> -  doCheck = false;
> -
> -  preCheck = ''
> -    export TRANSFORMERS_CACHE=$(mktemp -d)
> +  # The Python imports check runs huggingface-hub which needs a writable directory
> +  postInstall = ''

It doesn't work in preCheck, unfortunately. This runs before the checkPhase but after the install phase, and there's no pre-phase for this check.

Here's the log when I use `preCheck`. Notice the failing check.

```sh
Finished executing setuptoolsBuildPhase
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed txtai-7.4.0-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/3gynw3b2c22rmws3dzwzlsi1pm32z8gb-python3.12-txtai-7.4.0
checking for references to /build/ in /nix/store/3gynw3b2c22rmws3dzwzlsi1pm32z8gb-python3.12-txtai-7.4.0...
patching script interpreter paths in /nix/store/3gynw3b2c22rmws3dzwzlsi1pm32z8gb-python3.12-txtai-7.4.0
stripping (with command strip and flags -S -p) in  /nix/store/3gynw3b2c22rmws3dzwzlsi1pm32z8gb-python3.12-txtai-7.4.0/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/kyjwq17lm6lcja39l62i9k1wzpxrb6fi-python3.12-txtai-7.4.0-dist
checking for references to /build/ in /nix/store/kyjwq17lm6lcja39l62i9k1wzpxrb6fi-python3.12-txtai-7.4.0-dist...
patching script interpreter paths in /nix/store/kyjwq17lm6lcja39l62i9k1wzpxrb6fi-python3.12-txtai-7.4.0-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: txtai
There was a problem when trying to write in your cache folder (/homeless-shelter/.cache/huggingface/hub). You should set the environment variable TRANSFORMERS_CACHE to a writable directory.
Running phase: pytestCheckPhase
Executing pytestCheckPhase
```
