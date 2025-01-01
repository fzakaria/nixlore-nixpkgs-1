From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.manga-ocr
Date: Wed, 01 Jan 2025 12:08:26 +0000
Message-ID: <369935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369935
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

## Build log
```
$ nix build '.#python3Packages.manga-ocr'
```
Build Log
```
Successfully built manga_ocr-0.1.13-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for manga_ocr-0.1.13-py3-none-any.whl
  - numpy<2 not satisfied by version 2.2.0
```
## Additional context

Looks like the `numpy<2` [constraint](https://github.com/kha-white/manga-ocr/blob/c5c76c320ec29a355adb5c66dea665a380965ea1/pyproject.toml#L20) is causing issues.

I tried swapping in `numpy_1`, and that by itself wasn't enough to fix it, and I'm unsure if numpy2 actually causes real runtime issues or just a build failure.

`numpy_1` didn't fix it because pytorch pulls in numpy2, so they conflict if we swap only the direct dependency to numpy_1.

## Notify maintainers

@Laurent2916

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369935
