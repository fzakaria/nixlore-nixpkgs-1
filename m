From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: pull upstream flake changes
Date: Sat, 17 Feb 2024 13:07:19 +0000
Message-ID: <289513.rc1493334758@nixpkgs.nixlore.dev>
In-Reply-To: <289513.patch.03173009d5d5@nixpkgs.nixlore.dev>
References: <289513@nixpkgs.nixlore.dev> <289513.patch.03173009d5d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289513#discussion_r1493334758
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -45,94 +85,65 @@ effectiveStdenv.mkDerivation (finalAttrs: {
> [...]
> +    ++ optionals rocmSupport rocmBuildInputs
> +    ++ optionals vulkanSupport vulkanBuildInputs;
> 
>    cmakeFlags = [
> -    "-DLLAMA_NATIVE=OFF"
> -    "-DLLAMA_BUILD_SERVER=ON"
> +    # reduces performance drastically on some architectures
> +    (cmakeBool "LLAMA_NATIVE" false)

Iirc this corresponds to `-march=native`, so the comment should be "-march=native is non-deterministic, override with platform-specific flags instead"
