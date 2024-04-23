From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_llvmPackages=5F{12,13,14,15,16,17,18,git}.libcx?= =?utf-8?q?x:_merge_static_libc++ab=E2=80=A6?=
Date: Tue, 23 Apr 2024 07:39:55 +0000
Message-ID: <305876.rc1575793159@nixpkgs.nixlore.dev>
In-Reply-To: <305876.rc1575403962@nixpkgs.nixlore.dev>
References: <305876@nixpkgs.nixlore.dev> <305876.rc1575403962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305876#discussion_r1575793159
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/libcxx/default.nix b/pkgs/development/compilers/llvm/common/libcxx/default.nix
> @@ -67,6 +67,7 @@ let
>  
>    cxxCMakeFlags = [
>      "-DLIBCXX_CXX_ABI=${cxxabiName}"
> +    "-DLIBCXX_STATICALLY_LINK_ABI_IN_STATIC_LIBRARY=ON"

I think the idea is that for cxxabi sources other than an in-tree `libcxxabi` build (i.e. `system-libcxxabi`, `libcxxrt`, `libstdc++`, etc.) there isn't a source for the `.o` files constituting the cxxabi static lib.

Agreed that they _could_ have merged in the `.a` archive (as your initial PR did) though.

---

I'm actually not 100% certain what the "right" thing to do here is for cxxabis other than `libc++abi` — I assume the same motivations (wanting `-lc++ -static` to just work) apply?

As you pointed out earlier `libcxxrt` in nixpkgs doesn't expose a staticlib archive (but I think this [is a supported configuration that does get built](https://github.com/libcxxrt/libcxxrt/blob/25541e312f7094e9c90895000d435af520d42418/src/CMakeLists.txt#L26) and would be easy to have the nixpkgs package expose:
https://github.com/NixOS/nixpkgs/blob/e456543c9feae10cf7c71a76d419b26fed82d26d/pkgs/development/libraries/libcxxrt/default.nix#L16-L20)
