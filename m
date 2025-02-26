From: "boomshroom" <boomshroom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `pkgsi686Linux.nodejs`
Date: Wed, 26 Feb 2025 06:44:25 +0000
Message-ID: <372160.c2684053665@nixpkgs.nixlore.dev>
In-Reply-To: <372160@nixpkgs.nixlore.dev>
References: <372160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372160#issuecomment-2684053665
X-GitHub-Login: boomshroom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test calls `readdir`, which makes Glibc call `getdents64` and then check if the resulting inode and directory offset fit in 32 bits. While Bcachefs makes the inode 32-bit by default, the directory offset is 64-bit by default, and being a hash, it actually uses all 64-bits, which makes Glibc abort with `INLINE_SYSCALL_ERROR_RETURN_VALUE (EOVERFLOW)`.

The a few possible solutions:

1. make Glibc accept the 64-bit directory offsets
   * patch Glibc to do weird stuff returning 32-bit directory entries with bogus offsets while holding 64-bit values internally
   * set compile flags to make dirents use 64-bit offsets by default on 32-bit targets, such as `_FILE_OFFSET_BITS=64`
   * patch Nodejs to use `readdir64` instead of `readdir`
2. make Bcachefs output 32-bit directory offsets (Edit: these suggestions to use `crc32c` would currently not work, as bcachefs zero-extends the results, but Glibc expects them to be sign-extended)
   * set string hashing to use `crc32c` systemwide instead of `crc64` or `siphash`
   * patch Glibc to use `getdents` and patch bcachefs to emit and accept 32-bit hashes when called in 32-bit mode and using a 64-bit string hash.
   * patch bcachefs to enable setting the string hash per inode instead of just system-wide, and then setting the build directory to use crc32c when building 32-bit packages.

It's kind of like the y2k38 problem, but for directory offsets / filename hashes instead of for timestamps.
