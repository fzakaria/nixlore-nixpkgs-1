From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Restic: Service assumes --files-from is in use.
Date: Wed, 01 Nov 2023 00:05:55 +0000
Message-ID: <264696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264696
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Recent changes to the nixos/modules/services/backup/restic.nix assume the presence of the `--files-from` list even when it is not in use (it defaults to null). This prevents the service from running.

Problem line: https://github.com/NixOS/nixpkgs/blob/26ad83bc7bf6cf3c3c7ac0a2240825680b87513f/nixos/modules/services/backup/restic.nix#L338

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create  a backup service without the 'dynamicFilesFrom' option
2. Observe that `--files-from=` is included in the service's ExecStart
3. Observe service failing due to `no such file or directory` error

### Expected behavior
Argument should not be passed if `dynamicFilesFrom` is not in use

### Screenshots

### Additional context

### Notify maintainers

@i077 @mbrgm @dotlambda

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.9, NixOS, 23.11 (Tapir), 23.11.20231029.0cbe9f6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/264696
