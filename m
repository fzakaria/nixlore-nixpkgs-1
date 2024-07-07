From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: authelia: error loading secret permission denied
Date: Sun, 07 Jul 2024 23:22:08 +0000
Message-ID: <325374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325374
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Authelia can't read secrets provided by agenix..

### Steps To Reproduce
Steps to reproduce the behavior:
1. [Set up agenix](https://github.com/ryantm/agenix?tab=readme-ov-file#tutorial) with a dummy secret
2. Build with this config:
```nix
  age.secrets.dummy.file = ../secrets/dummy.age;
  services.authelia.instances.main = {
    enable = true;
    secrets = {
      jwtSecretFile = config.age.secrets.dummy.path;
      storageEncryptionKeyFile = config.age.secrets.dummy.path;
    };
  };
```
3. Check logs: `journalctl -xeu authelia-main`
```console
authelia[299368]: time="2024-07-08T01:00:48+02:00" level=error msg="Configuration: secrets: error loading secret path /run/agenix/dummy into key 'jwt_secret': open /run/agenix/dummy: permission denied"
authelia[299368]: time="2024-07-08T01:00:48+02:00" level=error msg="Configuration: secrets: error loading secret path /run/agenix/dummy into key 'storage.encryption_key': open /run/agenix/dummy: permission denied"
```
### Expected behavior
No permission issues.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Decrypted agenix secret files are only readable by root, but authelia (running under non-root) tries to directly read these files, causing the permission error.
For example the [transmission module](https://github.com/NixOS/nixpkgs/blob/9f4128e00b0ae8ec65918efeba59db998750ead6/nixos/modules/services/torrent/transmission.nix#L306-L308) uses `ExecPreStart` (which is running as root) of the service to read the decrypted secret, and after some modification it writes it to a file that is accessible by `cfg.user`, avoiding permission issues. Should we apply this concept to authelia too?

### Notify maintainers
@AndersonTorres @06kellyjac @dit7ya

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.36, NixOS, 24.11 (Vicuna), 24.11.20240703.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - nixpkgs: `/nix/store/8z0nbmykm29kigb9s338y1dm1yr4d7zy-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/325374
