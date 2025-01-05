From: "mrshiposha" <mrshiposha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: netbird: the final config files are world-readable (not from /nix/store)
Date: Sun, 05 Jan 2025 22:54:19 +0000
Message-ID: <371286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371286
X-GitHub-Login: mrshiposha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

The secrets in the generated config files are world-readable (though NOT from `/nix/store`).

## Steps To Reproduce

Steps to reproduce the behavior:

1. configure the netbird module and try to run it
2. `systemctl cat netbird-management.service`
3. Notice that the `ExecStart` contains `"management" "--config" "/var/lib/netbird-mgmt/management.json"`
4. `ls -l /var/lib/netbird-mgmt/management.json` shows `-rw-r--r--`, i.e. it's world-readable
5. `cat /var/lib/netbird-mgmt/management.json` contains the secrets exposed: ClientSecret, DataStoreEncryptionKey, etc.

## Expected behavior

It seems reasonable that secrets shouldn't be world-readable despite their location in the file system.

## Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.8, NixOS, 24.11 (Vicuna), 24.11.20250104.8f1fa8d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/bxgbwjm05kmrzvrfg59f3dzpxyvvhrx5-source`
```

## Notify maintainers

@PatrickDaG

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371286
