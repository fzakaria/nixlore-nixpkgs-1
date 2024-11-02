From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3.12Packages.python-on-whales fails pydantic dependency check
Date: Sat, 02 Nov 2024 02:15:47 +0000
Message-ID: <353040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353040
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior
1. Run any nixpkgs-review that triggers rebuilding python-on-whales (for example, python3Packages.aiohttp)
2. Observe:
```sh
       > adding 'python_on_whales-0.73.0.dist-info/LICENSE'
       > adding 'python_on_whales-0.73.0.dist-info/METADATA'
       > adding 'python_on_whales-0.73.0.dist-info/WHEEL'
       > adding 'python_on_whales-0.73.0.dist-info/entry_points.txt'
       > adding 'python_on_whales-0.73.0.dist-info/top_level.txt'
       > adding 'python_on_whales-0.73.0.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Successfully built python_on_whales-0.73.0-py3-none-any.whl
       > Finished creating a wheel...
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for python_on_whales-0.73.0-py3-none-any.whl
       >   - pydantic!=2.0.*,<3,>=2 not satisfied by version 1.10.16
```
It appears to be picking up the wrong pydantic.

### Notify maintainers

@bcdarwin
@natsukium has worked on differentiating pydantic 1 from 2

### Metadata
```sh
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.58, NixOS, 24.11 (Vicuna), 24.11.20241029.807e915`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - channels(root): `"nixos-23.05"`
 - channels(sec): `""`
 - nixpkgs: `/nix/store/m68ikm8045fj7ys7qvgr608z9l70hh1k-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/353040
