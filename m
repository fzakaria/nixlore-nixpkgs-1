From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Sat, 06 Jul 2024 13:23:02 +0000
Message-ID: <307880.rc1667366831@nixpkgs.nixlore.dev>
In-Reply-To: <307880.rc1667253464@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.rc1667253464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1667366831
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ld64/package.nix b/pkgs/by-name/ld/ld64/package.nix
> @@ -0,0 +1,184 @@
> [...]
> +    substituteInPlace src/ld/InputFiles.cpp \
> +      --subst-var-by libllvm '${lib.getLib llvm}'
> +    substituteInPlace src/ld/parsers/lto_file.cpp \
> +      --subst-var-by libllvm '${lib.getLib llvm}'
> +
> +    # Use portable includes
> +    substituteInPlace src/ld/code-sign-blobs/endian.h \
> +      --replace-fail '#include <machine/endian.h>' '#include <sys/types.h>'

The `std::atomics` change was done for Darwin, though the solution was chosen with Linux in mind. ld64 uses `os/lock_private.h`, which is not available in the 11.0 SDK in nixpkgs. I could vendor it, but I prefer to replace private APIs with non-private ones when I encounter them.

The digest change (to use OpenSSL) was done for Linux support before I realized the scope and stopped, but it also removes use of a several private APIs (corecrypto, `CommonCrypto/CommonDigestSPI.h`). Since ld64 just needs to calculate digest, it write shims to replace usage of those private APIs with OpenSSL.¹

corecrypto in particular is extremely non-free. Apple makes the source [available][2] under a “look but don’t use” license for verifying the implementation. The headers in xnu also have this license.

---

[1]: I opted to use shims instead of patching the usage directly to keep the size of the diff down. cctools-port also [uses][3] this approach, though they support using corecrypto if it’s available. I don’t because I want to use the same implementation on all platforms (but also licensing).

[2]: https://developer.apple.com/security/
[3]: https://github.com/tpoechtrager/cctools-port/tree/f28fb5e9c31efd3d0552afcce2d2c03cae25c1ca/cctools/ld64/src/3rd/compat_corecrypto
