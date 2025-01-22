From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] halide: 18.0.0 -> 19.0.0
Date: Wed, 22 Jan 2025 13:21:39 +0000
Message-ID: <375175.rc1925312946@nixpkgs.nixlore.dev>
In-Reply-To: <375175.patch.2fa5a892d927@nixpkgs.nixlore.dev>
References: <375175@nixpkgs.nixlore.dev> <375175.patch.2fa5a892d927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375175#discussion_r1925312946
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/halide/default.nix b/pkgs/development/compilers/halide/default.nix
> @@ -14,48 +15,78 @@
> [...]
>      "-DWITH_TEST_FUZZ=OFF"
> -    # Disable FetchContent for flatbuffers and use the version from nixpkgs instead
> -    "-DFLATBUFFERS_USE_FETCHCONTENT=OFF"
> -    "-DPYBIND11_USE_FETCHCONTENT=OFF"
> +    # Disable FetchContent and use versions from nixpkgs instead
> +    "-DHalide_USE_FETCHCONTENT=OFF"
> +    "-DHalide_WASM_BACKEND=${if wasmSupport then "wabt" else "OFF"}"
> +    "-DHalide_LLVM_SHARED_LIBS=${if wasmSupport then "ON" else "OFF"}"

same here
