From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama: remove dependency on`linuxPackages.nvidia_x11`, use `autoAddDriverRunpath` instead
Date: Sat, 29 Jun 2024 15:45:32 +0000
Message-ID: <323249.rc1659880237@nixpkgs.nixlore.dev>
In-Reply-To: <323249.patch.9f910d23b452@nixpkgs.nixlore.dev>
References: <323249@nixpkgs.nixlore.dev> <323249.patch.9f910d23b452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323249#discussion_r1659880237
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -189,7 +186,7 @@ goBuild ((lib.optionalAttrs enableRocm {
>    '' + lib.optionalString (enableRocm || enableCuda) ''
>      # expose runtime libraries necessary to use the gpu
>      mv "$out/bin/ollama" "$out/bin/.ollama-unwrapped"
> -    makeWrapper "$out/bin/.ollama-unwrapped" "$out/bin/ollama" ${wrapperOptions}
> +    makeWrapper "$out/bin/.ollama-unwrapped" "$out/bin/ollama" ${wrapperArgs}

```suggestion
    wrapProgram "$out/bin/ollama" ${wrapperArgs}
```
and delete the `mv "$out/bin/ollama" "$out/bin/.ollama-unwrapped"` line
