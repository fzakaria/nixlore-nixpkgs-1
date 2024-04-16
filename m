From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ollama fails to run: read only file system
Date: Tue, 16 Apr 2024 11:50:31 +0000
Message-ID: <304531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304531
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

```
апр 16 14:42:44 nixos systemd[1]: Started Server for local large language models.
апр 16 14:42:44 nixos ollama[19468]: Error: rename /mnt/nvme/ollama/models/blobs/sha256:04c54021011e980006d7b8cd0d441d53256f7b1cd5ea49271b134e0adbeb1008 /mnt/nvme/ollama/models/blobs/sha256-04c54021011e980006d7b8cd0d441d53256f7b1cd5ea49271b134e0adbeb1008: read-only file system
апр 16 14:42:44 nixos systemd[1]: ollama.service: Main process exited, code=exited, status=1/FAILURE
апр 16 14:42:44 nixos systemd[1]: ollama.service: Failed with result 'exit-code'.
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable ollama service
2. Set the model dir

### Expected behavior

Ollama should work, files and directories have rw permissions for anyone and the file system is not read-only.

It used to work before an update.

### Notify maintainers

@abysssol @onny

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.5, NixOS, 24.05 (Uakari), 24.05.20240410.1042fd8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.21.2`
 - channels(root): `"nixos"`
 - channels(suhr): `""`
 - nixpkgs: `/nix/store/r1g09wfd968168f6drdl7agfaf3msik4-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/304531
