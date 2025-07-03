From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Thu, 03 Jul 2025 21:17:32 +0000
Message-ID: <365057.rc2183765891@nixpkgs.nixlore.dev>
In-Reply-To: <365057.rc2173903091@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.rc2173903091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r2183765891
X-GitHub-Login: RossComputerGuy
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

Since we have `lib.systems.toolchain`, we can use that to easily help clean out `stdenv.hostPlatform` of the toolchain attributes. Now that logic is handled outside of this file for setting the new toolchain attributes.
