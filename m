From: "catleeball" <catleeball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enable kernel config option CONFIG_BCACHEFS_POSIX_ACL by default in kernels where bcachefs is available
Date: Sun, 14 Apr 2024 21:40:06 +0000
Message-ID: <304114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304114
X-GitHub-Login: catleeball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Using Nixos with kernel 6.8.4, the CONFIG_BCACHEFS_POSIX_ACL kernel option appears to be disabled. It would be nice if kernels where bcachefs is available, if this option would be enabled. This will allow users to set posix acls in bcachefs filesystems.


### Steps To Reproduce

Steps to reproduce the behavior:

1. Try using `setfacl` on a directory in a mounted bcachefs filesystem
2. Get error `Operation not supported`
3. Try re-mounting filesystem acl in mount options
4. Mount fails, unsupported option
5. Notice that kernel config option `CONFIG_BCACHEFS_POSIX_ACL` is not set
6. Need to build a custom kernel to enable ACLs
7. Frown :(


### Expected behavior

CONFIG_BCACHEFS_POSIX_ACL is set by default in kernels where bcachefs is available, and I can happily mount my bcachefs filesystems with the posix acl mount option and set acls in peace.


### Additional context

Thank you for your hard work. :)


### Notify maintainers

@Madouura , @davidak 

(I wasn't sure if I should CC bcachefs maintainers or nixos kernel maintainers. Please let me know if I should tag someone else)


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 $ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.4, NixOS, 23.11 (Tapir), 23.11.6272.51651a540816`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/304114
