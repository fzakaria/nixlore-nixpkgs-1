From: "NoraCodes" <NoraCodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Setting "local_lock" on NFS mounts doesn't work
Date: Wed, 21 Feb 2024 01:35:42 +0000
Message-ID: <290332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290332
X-GitHub-Login: NoraCodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Settings `local_lock` in the `options` of NFS mounts results in no change.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Configure an NFS mount via `fileSystems`.
2. Set `fileSystems.*.options` to `[ "local_lock=all" ]` (or `=posix`, or `=flock`)
3. Run `mount` on the resulting system and observe that `local_lock` is set to `none`.

### Expected behavior
This option should be set correctly on the resulting system.

### Notify maintainers

@wkennington @justinlovinger @aanderse 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

**Build machine:**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.0-17-amd64, Debian GNU/Linux, 12 (bookworm), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.19.3`
 - nixpkgs: `/nix/store/c3lcwv4zcksbn2kfc6i0g46pa3jjvank-source`
 ```

**Target machine:***
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.77, NixOS, 23.11 (Tapir), 23.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"home-manager-23.11.tar.gz, nixos-23.11, nixpkgs-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/290332
