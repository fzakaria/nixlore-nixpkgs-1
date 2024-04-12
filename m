From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{12,13,14,15,16,17,18,git}: use common libcxx
Date: Fri, 12 Apr 2024 05:11:45 +0000
Message-ID: <303449.rc1562020832@nixpkgs.nixlore.dev>
In-Reply-To: <303449.rc1562019330@nixpkgs.nixlore.dev>
References: <303449@nixpkgs.nixlore.dev> <303449.rc1562019330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303449#discussion_r1562020832
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/libcxx/default.nix b/pkgs/development/compilers/llvm/common/libcxx/default.nix
> @@ -13,13 +26,33 @@
> [...]
> +      cp -r ${monorepoSrc}/runtimes "$out"
> +    '' + (lib.optionalString (cxxabi == null) ''
> +      cp -r ${monorepoSrc}/libcxxabi "$out"
> +    '')) else src;
> +
> +  cxxabiCMakeFlags = lib.optionals (lib.versionAtLeast release_version "18") [
> +    "-DLIBCXXABI_USE_LLVM_UNWINDER=OFF"
> +  ] ++ lib.optionals (useLLVM && !stdenv.hostPlatform.isWasm) [

Version isn't an integer which is why we use `lib.versionAtLeast release_version "18"`. I will apply how you have the other parts though.
