From: "smaeul" <smaeul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/modules/tasks/filesystems/xfs.nix: XFS no longer depends on crc32c module as of Linux v6.14
Date: Fri, 02 May 2025 15:30:53 +0000
Message-ID: <403652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403652
X-GitHub-Login: smaeul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

The XFS NixOS module adds the `crc32c` kernel module to the initramfs, but this module may not be available in all v6.14+ kernels that support XFS.

```
    boot.initrd.availableKernelModules = mkIf inInitrd [
      "xfs"
      "crc32c"
    ];
```


### Steps to reproduce

Build a kernel with a custom configuration where:

```
CONFIG_XFS_FS=m # or y
# CONFIG_CRYPTO_CRC32C is not set

```

### Expected behaviour

Building the initramfs should succeed

### Screenshots

_No response_

### Relevant log output

```console
error: builder for '/nix/store/dkdqyp9fq6jq8n4ayw5birq9aqqly9kb-linux-6.14.4-modules-shrunk.drv' failed with exit code 1;
       last 5 log lines:
       > kernel version is 6.14.4
       > root module: xfs
       >   copying dependency: /nix/store/hkwsf5g5ca0iy9saixkzf7zkf5g5r5pc-linux-6.14.4-modules/lib/modules/6.14.4/kernel/fs/xfs/xfs.ko
       > root module: crc32c
       > modprobe: FATAL: Module crc32c not found in directory /nix/store/hkwsf5g5ca0iy9saixkzf7zkf5g5r5pc-linux-6.14.4-modules/lib/modules/6.14.4
       For full logs, run 'nix log /nix/store/dkdqyp9fq6jq8n4ayw5birq9aqqly9kb-linux-6.14.4-modules-shrunk.drv'.
```

### Additional context

See this patch which removed the (transitive) dependency: https://lore.kernel.org/all/20241202010844.144356-16-ebiggers@kernel.org/

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.17, NixOS, 25.05 (Warbler), 25.05.20250307.36fd87b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/pqgpwakx0m4r75zg34954w5mwi5shg89-source`

(the new nixpkgs version is `25.05.20250429.46e634b`)

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/403652
