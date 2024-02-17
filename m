From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: pull upstream flake changes
Date: Sat, 17 Feb 2024 13:05:56 +0000
Message-ID: <289513.rc1493334228@nixpkgs.nixlore.dev>
In-Reply-To: <289513.patch.03173009d5d5@nixpkgs.nixlore.dev>
References: <289513@nixpkgs.nixlore.dev> <289513.patch.03173009d5d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289513#discussion_r1493334228
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -45,94 +85,65 @@ effectiveStdenv.mkDerivation (finalAttrs: {
>        --replace '[bundle pathForResource:@"ggml-metal" ofType:@"metal"];' "@\"$out/bin/ggml-metal.metal\";"
>    '';
>  
> -  nativeBuildInputs = [ cmake ] ++ lib.optionals blasSupport [ pkg-config ] ++ lib.optionals cudaSupport [
> +  nativeBuildInputs = [ cmake ninja pkg-config git ]
> +    ++ optionals blasSupport [ pkg-config ]

Listing pkg-config twice
