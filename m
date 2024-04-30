From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: guix service fails using immutable etc
Date: Tue, 30 Apr 2024 16:32:37 +0000
Message-ID: <308040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308040
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
using immutable `etc` the `guix` service seems to fail.

### Steps To Reproduce
Steps to reproduce the behavior:
1. use a nixos config including:
    ```nix
    services.guix.enable = true;
    system.etc.overlay = {
      enable = true;
      mutable = false;
    };
    ```
2. boot
3. find script [`guix-authorize-keys`](https://github.com/NixOS/nixpkgs/blob/50def3944a2023c5f52f5796257c76fa75a3ee71/nixos/modules/services/misc/guix/default.nix#L257) fails:

    ```
    guix archive: error: mkdir: Read-only file system
    Activation script snippet 'guix-authorize-keys' failed (1)
    ```

### Expected behavior
no failure.

### Additional information
`guix archive --authorize` [allegedly](https://guix.gnu.org/manual/en/html_node/Invoking-guix-archive.html#index-authorizing_002c-archives) manages keys in `/etc/guix/acl`, which appears to clash with using an immutable `/etc`.

### Notify maintainers

@cafkafk @foo-dogsquared

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.6-zen1, NixOS, 24.05 (Uakari), 24.05.20240425.ebee8d1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/run/current-system/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/308040
