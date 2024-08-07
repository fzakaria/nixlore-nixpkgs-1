From: "bobbobbio" <bobbobbio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python311Packages.grpcio-tools fails to import _protoc_compiler so file
Date: Wed, 07 Aug 2024 18:21:01 +0000
Message-ID: <333054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333054
X-GitHub-Login: bobbobbio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
This package `python311Packages.grpcio-tools` on the latest revision seems to be broken for some reason
```
+ python3 -m grpc_tools.protoc -Icrates/maelstrom-client-base/src/ --python_out=target/py --pyi_out=target/py --grpc_python_out=target/py crates/maelstrom-client-base/src/items.proto
Traceback (most recent call last):
  File "<frozen runpy>", line 198, in _run_module_as_main
  File "<frozen runpy>", line 88, in _run_code
  File "/nix/store/w6nad14j0acaiwf89y44752rr3fxinz0-python3.11-grpcio-tools-1.64.1/lib/python3.11/site-packages/grpc_tools/protoc.py", line 20, in <module>
    from grpc_tools import _protoc_compiler
ImportError: cannot import name '_protoc_compiler' from 'grpc_tools' (/nix/store/w6nad14j0acaiwf89y44752rr3fxinz0-python3.11-grpcio-tools-1.64.1/lib/python3.11/site-packages/grpc_tools/__init__.py)
```
### Steps To Reproduce
install `python311Packages.grpcio-tools`
run `python3 -c 'import grpc_tools.protoc'`

### Expected behavior
It should import just fine, and did previously

### Additional context
I was able to bisect the issue to one of these two commits
```
commit 8e447d925780431dd4687bb66ec936b629cc54bd
Author: R. RyanTM <ryantm-bot@ryantm.com>
Date:   Sat Jul 6 01:44:25 2024

    python311Packages.mlflow: 2.14.0 -> 2.14.2

commit 017a63ea4da445fc039b5152069d11b4db51887a
Merge: 83aaf6183611 d976a6718912
Author: 7c6f434c <7c6f434c@mail.ru>
Date:   Sat Jul 6 01:40:25 2024

    Merge pull request #324900 from reckenrode/zsh-texinfo-fix

    zsh: fix compatibility with texinfo 7.1
```
I had issues using `017a63ea4da445fc039b5152069d11b4db51887a` so I couldn't test it, but after one of these commits it fails to work for some reason

### Notify maintainers
@mweinelt

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-39-generic, Ubuntu, 24.04 LTS (Noble Numbat), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/333054
