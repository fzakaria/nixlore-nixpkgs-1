From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] boost: fix cross-compilation for Darwin
Date: Fri, 11 Oct 2024 00:17:32 +0000
Message-ID: <346954.rc1796247481@nixpkgs.nixlore.dev>
In-Reply-To: <346954.patch.90df0c3ed879@nixpkgs.nixlore.dev>
References: <346954@nixpkgs.nixlore.dev> <346954.patch.90df0c3ed879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346954#discussion_r1796247481
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/boost-build/default.nix b/pkgs/development/tools/boost-build/default.nix
> @@ -36,10 +36,10 @@ stdenv.mkDerivation {
> [...]
>  
> -  # Upstream defaults to gcc on darwin, but we use clang.
>    postPatch = ''
> -    substituteInPlace src/build-system.jam \
> -    --replace "default-toolset = darwin" "default-toolset = clang-darwin"
> +    # Upstream uses arm64, but nixpkgs uses aarch64.
> +    substituteInPlace src/tools/clang.jam \
> +      --replace-fail 'arch = arm64' 'arch = aarch64'

I wonder if we should consider adding aliases for this to our LLVM build at some point…
