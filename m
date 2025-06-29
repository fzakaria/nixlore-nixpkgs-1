From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Sun, 29 Jun 2025 20:18:09 +0000
Message-ID: <365057.rc2173903091@nixpkgs.nixlore.dev>
In-Reply-To: <365057.patch.93200bdb1707@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.patch.93200bdb1707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r2173903091
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -82,6 +82,12 @@ rec {
> [...]
>      useAndroidPrebuilt = false;
>      useLLVM = true;
> +    cc = "clang";
> +    bintools = "llvm";
> +    cxxlib = "libcxx";
> +    cxxrtlib = "libcxxabi";
> +    unwindlib = "libunwind";
> +    rtlib = "compiler-rt";

I don’t think we should set these while they’re redundant to `useLLVM` (since they couldn’t be any other possible value, and adjusting them won’t work, and it means that e.g. `lib.systems.examples.aarch64-freebsd // { useLLVM = false; }` becomes broken for no good reason).
