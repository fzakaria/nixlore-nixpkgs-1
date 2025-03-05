From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Wed, 05 Mar 2025 13:41:10 +0000
Message-ID: <367695.rc1981419916@nixpkgs.nixlore.dev>
In-Reply-To: <367695.patch.b03b26488c8d@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev> <367695.patch.b03b26488c8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#discussion_r1981419916
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/clr/default.nix b/pkgs/development/rocm-modules/6/clr/default.nix
> @@ -135,88 +164,129 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
>      substituteInPlace hipamd/src/hip_embed_pch.sh \
> -      --replace "\''$LLVM_DIR/bin/clang" "${clang}/bin/clang"
> -
> -    # https://lists.debian.org/debian-ai/2024/02/msg00178.html
> -    substituteInPlace rocclr/utils/flags.hpp \
> -      --replace-fail "HIP_USE_RUNTIME_UNBUNDLER, false" "HIP_USE_RUNTIME_UNBUNDLER, true"
> +      --replace "\''$LLVM_DIR/bin/clang" "${hipClangPath}/clang"

```suggestion
      --replace-fail "\''$LLVM_DIR/bin/clang" "${hipClangPath}/clang"
```
