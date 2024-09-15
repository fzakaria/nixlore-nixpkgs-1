From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: add cuda-merged to buildInputs
Date: Sun, 15 Sep 2024 19:14:06 +0000
Message-ID: <342127.rc1760277620@nixpkgs.nixlore.dev>
In-Reply-To: <342127.rc1760276102@nixpkgs.nixlore.dev>
References: <342127@nixpkgs.nixlore.dev> <342127.rc1760276102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342127#discussion_r1760277620
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -141,6 +141,7 @@ goBuild (
>      buildInputs =
>        lib.optionals enableRocm (rocmLibs ++ [ libdrm ])
>        ++ lib.optionals enableCuda [
> +        cudaToolkit

I have no attachment to this fix, but without this ollama was unable to find `libcudart.so.12` at runtime. 

```
Sep 07 15:59:47 sink1 ollama[1314]: /tmp/ollama1289771407/runners/cuda_v12/ollama_llama_server: error while loading shared libraries: libcudart.so.12: cannot open shared object file: No such file or directory
```

Note that you may not see this issue if you build and run on the same system, as the path will exist in the store at runtime already.
