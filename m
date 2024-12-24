From: "CajuM" <CajuM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC: Slow dynamic linker resolution of shared libraries
Date: Tue, 24 Dec 2024 05:14:01 +0000
Message-ID: <367683.c2560662878@nixpkgs.nixlore.dev>
In-Reply-To: <367683@nixpkgs.nixlore.dev>
References: <367683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367683#issuecomment-2560662878
X-GitHub-Login: CajuM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The idea to use absolute paths in soname is not new. I think the last time I saw that it being tried, it caused some crashes. In theory it should work but it would require a more intelligent linker wrapper. The wrapper would require to lookup the sonames within the provided linker paths. It would make patchelf for stdenv unnecessary. Also check out this issue: #362353

The crashes that I saw were related to libc.so.6 IIRC. This was the bug and it got fixed: https://sourceware.org/bugzilla/show_bug.cgi?id=22787 . We don't use hwcaps directories, instead we link optimized symbols into libc directly, so we don't need additional rpaths.

An alternative would be a per-app `ld.so.cache`, it should be "easy" to implement. We could modify the dynamic linker to look for LD_SO_CACHE in an ELF symbol, including DSO's recursively. Adding this to DSO's is required as scripting languages such as Python import DSO's using dlopen. So, each ELF would have this symbol or note and we'd read `ld.so.cache`'s cache path from it or we could just embed it in the symbol/note to avoid unnecessary stats/opens.

Or if we want to take from Guix(https://guix.gnu.org/en/blog/2021/taming-the-stat-storm-with-a-loader-cache/) we can look-up ld.so.cache in `$out/etc/ld.so.cache`. They use `${ORIGIN}/../etc/ld.so.cache`. That would be a bad idea as executables can be in arbitrary locations compared to the root of the package. The root of the package can be easily found by looking-up the next directory after `/nix/store` in the exec's path this would cause some issues for those who use different store paths.
