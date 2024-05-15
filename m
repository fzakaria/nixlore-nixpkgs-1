From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/kanidm: server wants to write to /var/lib/kanidm/kanidm.db.klock which is mounted read-only
Date: Wed, 15 May 2024 18:24:39 +0000
Message-ID: <312012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312012
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The server service in the kanidm module has too restrictive permissions, specifically BindReadOnlyPaths=/var/lib/kanidm. The server tries to create a lock file in that directory.

> May 15 20:07:37 vineta systemd[1]: Started kanidm identity management daemon.
> May 15 20:07:37 vineta kanidmd[418850]: Log filter: Info
> May 15 20:07:37 vineta kanidmd[418850]: 00000000-0000-0000-0000-000000000000 WARN     🚧 [warn]: WARNING: /nix/store/xx7295ahrl1009z17lmjp1bfqmf8c67g-server.toml has 'everyone' permission bits in the mode. This could be a security risk ...
> May 15 20:07:37 vineta kanidmd[418850]: 00000000-0000-0000-0000-000000000000 ERROR    🚨 [error]: ERROR: Refusing to start - unable to create kanidm exclusive lock at /var/lib/kanidm/kanidm.db.klock - Os { code: 30, kind: ReadOnlyFilesystem, message: "Read-only file system" }
> May 15 20:07:37 vineta kanidmd[418850]: Logging pipeline completed shutdown
> May 15 20:07:37 vineta systemd[1]: kanidm.service: Main process exited, code=exited, status=1/FAILURE

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set services.kanidm.enableServer = true and necessary configuration (tls_chain, tls_key, bindaddress, domain, origin)

### Expected behavior
The server can create the lock file.

### Notify maintainers

@erictapen @Flakebi

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.28, NixOS, 24.05 (Uakari), 24.05.20240501.e166a07`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.20.5`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/312012
