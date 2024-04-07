From: "ostrolucky" <ostrolucky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chisel-server minimal service config segfaults
Date: Sun, 07 Apr 2024 12:28:03 +0000
Message-ID: <302327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302327
X-GitHub-Login: ostrolucky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
At the moment, looks like chisel-server service integration is not working. Program seems to crash with these journalctl logs
```
apr 07 14:25:45 Kaby-Lake systemd[1]: Started Chisel Tunnel Server.
apr 07 14:25:46 Kaby-Lake systemd[1]: chisel-server.service: Main process exited, code=dumped, status=31/SYS
apr 07 14:25:46 Kaby-Lake systemd[1]: chisel-server.service: Failed with result 'core-dump'.
```

However, if I run whatever was generated for ExecStart manually under my user, program doesn't crash.

### Steps To Reproduce
Apply this nixos config
```nix
services.chisel-server.enable = true;
```

### Notify maintainers
@yu-re-ka 

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.75, NixOS, 24.05 (Uakari), 24.05.20240403.fd281bd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/n2g5cqwv8qf5p6vjxny6pg3blbdij12k-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/302327
