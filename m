From: "dchambers" <dchambers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Compile in support for all current ROCm cards
Date: Sun, 31 Dec 2023 22:50:12 +0000
Message-ID: <277981.rc1438936894@nixpkgs.nixlore.dev>
In-Reply-To: <277981.patch.967d7087112d@nixpkgs.nixlore.dev>
References: <277981@nixpkgs.nixlore.dev> <277981.patch.967d7087112d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277981#discussion_r1438936894
X-GitHub-Login: dchambers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -105,6 +105,12 @@ stdenv.mkDerivation (finalAttrs: {
>      "-DCMAKE_C_COMPILER=hipcc"
>      "-DCMAKE_CXX_COMPILER=hipcc"
>      "-DCMAKE_POSITION_INDEPENDENT_CODE=ON"
> +
> +    # Build all targets supported by rocBLAS. When updating search for TARGET_LIST_ROCM

This code snippet was lifted from the `llama.cpp` repo:

- https://github.com/ggerganov/llama.cpp/blob/e39106c0554cbd0e9310e08fb3b2a577ea4b6273/.devops/nix/package.nix#L185C9-L189C166
