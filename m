From: "C0D3-M4513R" <C0D3-M4513R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cryptsetup fails to open partition with TPM
Date: Sun, 21 Jan 2024 08:59:59 +0000
Message-ID: <282526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282526
X-GitHub-Login: C0D3-M4513R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Get a LUKS partition with a TPM key
2. Try to open said partition with only the TPM

### Expected behavior
A clear and concise description of what you expected to happen.

The partition just opens when doing e.g. `sudo cryptsetup open --token-only --debug --test-passphrase /dev/nvme0n1p3`

### Screenshots
If applicable, add screenshots to help explain your problem.

cryptsetup open
```
# cryptsetup 2.6.1 processing "cryptsetup open --token-only --debug --test-passphrase /dev/nvme0n1p3"
# Verifying parameters for command open.
# Running command open.
# Installing SIGINT/SIGTERM handler.
# Unblocking interruption on signal.
# Allocating context for crypt device /dev/nvme0n1p3.
# Trying to open and read device /dev/nvme0n1p3 with direct-io.
# Initialising device-mapper backend library.
# Trying to load any crypt type from device /dev/nvme0n1p3.
# Crypto backend (OpenSSL 3.0.12 24 Oct 2023 [default][legacy]) initialized in cryptsetup library version 2.6.1.
# Detected kernel Linux 6.1.69 x86_64.
# Loading LUKS2 header (repair disabled).
# Acquiring read lock for device /dev/nvme0n1p3.
# Opening lock resource file /run/cryptsetup/L_259:3
# Verifying lock handle for /dev/nvme0n1p3.
# Device /dev/nvme0n1p3 READ lock taken.
# Trying to read primary LUKS2 header at offset 0x0.
# Opening locked device /dev/nvme0n1p3
# Verifying locked device handle (bdev)
# LUKS2 header version 2 of size 16384 bytes, checksum sha256.
# Checksum:9ecc9337b52680b5a74c6a83e195e5451083e11b80e17592a2868413cdbe8c60 (on-disk)
# Checksum:9ecc9337b52680b5a74c6a83e195e5451083e11b80e17592a2868413cdbe8c60 (in-memory)
# Trying to read secondary LUKS2 header at offset 0x4000.
# Reusing open ro fd on device /dev/nvme0n1p3
# LUKS2 header version 2 of size 16384 bytes, checksum sha256.
# Checksum:71499ecb102c1c66aaa35851c49e70519f706d909b0e032c5d0f53db5cae7301 (on-disk)
# Checksum:71499ecb102c1c66aaa35851c49e70519f706d909b0e032c5d0f53db5cae7301 (in-memory)
# Device size 1022596481024, offset 16777216.
# Device /dev/nvme0n1p3 READ lock released.
# PBKDF argon2id, time_ms 2000 (iterations 0), max_memory_kb 1048576, parallel_threads 4.
# Checking volume passphrase using token (any type) -1.
# Token 0 unusable for segment 0 with desired keyslot priority 2.
# Token 1 unusable for segment 0 with desired keyslot priority 2.
# Token 0 unusable for segment 0 with desired keyslot priority 1.
# Token 1 unusable for segment 0 with desired keyslot priority 1.
No usable token is available.
# Releasing crypt device /dev/nvme0n1p3 context.
# Releasing device-mapper backend.
# Closing read only fd for /dev/nvme0n1p3.
Command failed with code -1 (wrong or missing parameters).
```
cryptsetup luksDump
```
LUKS header information
Version:        2
Epoch:          12
Metadata area:  16384 [bytes]
Keyslots area:  16744448 [bytes]
UUID:           f1d7fec1-30f4-4a35-b9a8-8a5812adf3ff
Label:          (no label)
Subsystem:      (no subsystem)
Flags:          (no flags)

Data segments:
  0: crypt
        offset: 16777216 [bytes]
        length: (whole device)
        cipher: aes-xts-plain64
        sector: 512 [bytes]

Keyslots:
  0: luks2
        Key:        512 bits
        Priority:   normal
        Cipher:     aes-xts-plain64
        Cipher key: 512 bits
        PBKDF:      argon2id
        Time cost:  8
        Memory:     1048576
        Threads:    4
        Salt:       a5 7f 55 68 13 f6 b3 fc f9 4c 1c fc 09 95 c0 a5 
                    8d c3 98 c4 87 5e a2 9a 70 6a 13 2b 62 50 10 e4 
        AF stripes: 4000
        AF hash:    sha256
        Area offset:32768 [bytes]
        Area length:258048 [bytes]
        Digest ID:  0
  1: luks2
        Key:        512 bits
        Priority:   normal
        Cipher:     aes-xts-plain64
        Cipher key: 512 bits
        PBKDF:      argon2id
        Time cost:  8
        Memory:     1048576
        Threads:    4
        Salt:       f0 82 5a 60 7a fe 87 f5 48 15 e8 5b c7 d9 f2 0d 
                    12 8d bb ee 01 c7 08 ed ac b0 46 3d 7d 43 bc ac 
        AF stripes: 4000
        AF hash:    sha256
        Area offset:290816 [bytes]
        Area length:258048 [bytes]
        Digest ID:  0
Tokens:
  0: systemd-tpm2
  1: systemd-tpm2
Digests:
  0: pbkdf2
        Hash:       sha256
        Iterations: 330989
        Salt:       2a 28 1d e6 ef 4f fd fe 01 96 3b 61 fc 7a 1d 8b 
                    41 b3 de 55 c3 e3 e6 db f5 39 3b 0c e0 b0 ed 92 
        Digest:     1e 73 c1 bd b9 86 73 34 4e 94 b2 c6 7f d9 0f d1 
                    a0 34 71 e3 71 d2 ac 82 f5 f4 81 d2 42 53 c3 20 

```
Also how do I cleanup the multiple token entries?
I ideally should remove all tokens and enroll a new tpm key again.
This would also be good to know, if I ever decide/need to update secureboot dbs.

Another thing that I'm wondering is why `systemd-cryptsetup` does not exist in my path.
The arch wiki suggest trying `systemd-cryptsetup attach mapping_name /dev/sdX - tpm2-device=auto`, but that doesn't work for me, because the command itself cannot be found?
I heard, that it's as a binary maybe in the `systemd` nix-store somewhere? Having this command accessible makes about as much sense as having `systemd-cryptenroll` accssible in my eyes.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.69, NixOS, 23.11 (Tapir), 23.11.20240101.2d2ea8e`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/282526
