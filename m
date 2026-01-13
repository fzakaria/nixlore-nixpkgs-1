From: "Rucadi" <Rucadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitnet: init at 0-unstable-2025-06-03
Date: Tue, 13 Jan 2026 09:57:24 +0000
Message-ID: <406745.rc2685681052@nixpkgs.nixlore.dev>
In-Reply-To: <406745.rc2683586547@nixpkgs.nixlore.dev>
References: <406745@nixpkgs.nixlore.dev> <406745.rc2683586547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406745#discussion_r2685681052
X-GitHub-Login: Rucadi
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

That's totally on point, probably it shouldn't be forcing a model.
