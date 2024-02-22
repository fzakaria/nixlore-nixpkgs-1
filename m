From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: compiler-rt (x86_64-linux -> aarch64-android)
Date: Thu, 22 Feb 2024 11:30:55 +0000
Message-ID: <269077.c1959260417@nixpkgs.nixlore.dev>
In-Reply-To: <269077@nixpkgs.nixlore.dev>
References: <269077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269077#issuecomment-1959260417
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@t184256 Thanks for reminding me about Nix-on-droid!
I can't get `llvmPackages_16.libraries.libcxxabi` to build:
```
libcxxabi-aarch64-unknown-linux-android> aarch64-unknown-linux-android-ld.lld: error: undefined symbol: __aarch64_swp8_acq_rel
libcxxabi-aarch64-unknown-linux-android> aarch64-unknown-linux-android-ld.lld: error: undefined symbol: __aarch64_ldadd4_acq_rel
libcxxabi-aarch64-unknown-linux-android> aarch64-unknown-linux-android-ld.lld: error: undefined symbol: __aarch64_ldadd8_acq_rel
```
with the configurations of `clang_rt.crtbegin_shared-*.o` or `clang_rt.crtbegin-*.o`, although I can find the symbols in both versions' `lib/linux/libclang_rt.builtins-aarch64-android.a`.
