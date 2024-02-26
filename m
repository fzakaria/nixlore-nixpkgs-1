From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: pull upstream flake changes
Date: Mon, 26 Feb 2024 22:34:52 +0000
Message-ID: <289513.rc1503398626@nixpkgs.nixlore.dev>
In-Reply-To: <289513.patch.03173009d5d5@nixpkgs.nixlore.dev>
References: <289513@nixpkgs.nixlore.dev> <289513.patch.03173009d5d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289513#discussion_r1503398626
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -15,124 +15,134 @@
> [...]
> +    ++ optionals openclSupport [ clblast ]
> +    ++ optionals rocmSupport rocmBuildInputs
> +    ++ optionals vulkanSupport vulkanBuildInputs;
> 
>    cmakeFlags = [
> -    "-DLLAMA_NATIVE=OFF"
> -    "-DLLAMA_BUILD_SERVER=ON"
> +    # -march=native is non-deterministic override with platform-specific flags instead

```suggestion
    # -march=native is non-deterministic; override with platform-specific flags if needed
```
