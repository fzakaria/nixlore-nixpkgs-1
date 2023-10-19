From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: debugpy halts any build at the check phase
Date: Thu, 19 Oct 2023 08:30:55 +0000
Message-ID: <262000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262000
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I use [`debugpy`](https://github.com/NixOS/nixpkgs/blob/ca012a02bf8327be9e488546faecae5e05d7d749/pkgs/development/python-modules/debugpy/default.nix) indirectly using [`vscode-extensions.ms-python.python`](https://github.com/NixOS/nixpkgs/blob/ca012a02bf8327be9e488546faecae5e05d7d749/pkgs/applications/editors/vscode/extensions/ms-python.python/default.nix). Whenever I build my configuration with this extension, it halts at `pytestCheckPhase` at 94%. Even after waiting for hours, it remains like this.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Build `debugpy` using `nix-shell -p python310Packages.debugpy`
2. See build halt at 94%

### Expected behavior
The package builds without hanging.

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/43472218/a9968994-e8ec-4537-a2ae-befe3803fbd1)

### Additional context
I have tested this with `debugpy` using `python311` instead of `python310` and it works just fine.

### Notify maintainers

debugpy - @kira-bruneau, if possible, fix this issue with Python 3.10
ms-python - @jraygauthier @jfchevrette, if possible, use Python 3.11 so that this bug is fixed until it's fixed in debugpy itself

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.55, NixOS, 23.11 (Tapir), 23.11.20230925.6500b45`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/store/i6hq63805y784dml4j8pgkrz3lryxzld-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/262000
