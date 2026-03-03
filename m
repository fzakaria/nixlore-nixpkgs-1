From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitnet: init at 0-unstable-2025-06-03
Date: Tue, 03 Mar 2026 09:14:34 +0000
Message-ID: <406745.rc2877047668@nixpkgs.nixlore.dev>
In-Reply-To: <406745.rc2683586547@nixpkgs.nixlore.dev>
References: <406745@nixpkgs.nixlore.dev> <406745.rc2683586547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406745#discussion_r2877047668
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

I now understand this. I think that it makes sense to wrap it, but instead of wrapping the downloaded model, we should wrap the model produced by `prepare_model()` in the `setup_env.py`. That function is currently inhibited (see above), so if we change the model name, there's no guarantee it will work with the model if changing the `modelRepo` too.

So, if you want to fully support configurability, I think you should follow my other comments. Otherwise, I think you could remove `modelRepo` completely for a first approach.
