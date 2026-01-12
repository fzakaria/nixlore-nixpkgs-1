From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitnet: init at 0-unstable-2025-06-03
Date: Mon, 12 Jan 2026 19:26:01 +0000
Message-ID: <406745.rc2683586547@nixpkgs.nixlore.dev>
In-Reply-To: <406745.patch.c2f08a9f944d@nixpkgs.nixlore.dev>
References: <406745@nixpkgs.nixlore.dev> <406745.patch.c2f08a9f944d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406745#discussion_r2683586547
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitnet/package.nix b/pkgs/by-name/bi/bitnet/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +    cp bin/llama-cli $out/bin
> +    cp 3rdparty/llama.cpp/ggml/src/libggml.so $out/lib
> +    cp 3rdparty/llama.cpp/src/libllama.so $out/lib
> +
> +    patchelf --add-rpath $out/lib $out/bin/llama-cli
> +    patchelf --shrink-rpath --allowed-rpath-prefixes ${builtins.storeDir} $out/lib/* $out/bin/*
> +    wrapProgram $out/bin/llama-cli \
> +      --add-flags "-m ${modelRepo}"

Isn't it a bit weird that you force this model? What if I want to use bitnet to run other model such as https://huggingface.co/jpacifico/Aramis-2B-BitNet-b1.58-i2s-GGUF?

Wouldn't it make more sense to just package bitnet, and let the user choose the model?
