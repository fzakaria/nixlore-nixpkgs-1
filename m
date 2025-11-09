From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vintagestory: modernize
Date: Sun, 09 Nov 2025 07:43:39 +0000
Message-ID: <420002.rc2507672369@nixpkgs.nixlore.dev>
In-Reply-To: <420002.rc2249949289@nixpkgs.nixlore.dev>
References: <420002@nixpkgs.nixlore.dev> <420002.rc2249949289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420002#discussion_r2507672369
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vintagestory/package.nix b/pkgs/by-name/vi/vintagestory/package.nix
> @@ -75,22 +75,27 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -      --set-default mesa_glthread true \
> -      --add-flags $out/share/vintagestory/Vintagestory.dll
> +  preFixup =
> +    let
> +      wrapperFlags = lib.trim ''
> +        --prefix LD_LIBRARY_PATH : "${finalAttrs.runtimeLibs}" \
> +        --set-default mesa_glthread true
> +      '';

1. `runtimeLibs` is not a Bash array without `__structuredAttrs = true`. If you reference it as a Bash array, Bash will coerce it into an array and place the original `"$runtimeLibs"` value into the first argument. Even though the result happens to be the same as referencing as "$runtimeLibs", it's semantically incorrect.

   `"$runtimeLibs"` is in fact semantically correct in the context of `__structuredAttrs = false`. If you want to make it `__structuredAttrs = true`-ready, use `"''${runtimeLibs[*]}"`.

2. What you call `wrapperFlags` is more commonly named `makeWrapperArgs`.   By using `__structuredAttrs = true`, you can pass `makeWrapperArgs` to `stdenv.mkDerivation` directly, and reference it as a Bash associative array:
   ```nix
   makeWrapperArgs = [
     "--set-default"
     "mesa_glthread"
     "true"
   ];

   preFixup = ''
     makeWrapperArgs+=(--prefix LD_LIBRARY_PATH : ''${runtimeLibs[*]})

     makeWrapper ${lib.getExe dotnet-runtime_8} $out/bin/vintagestory "''${makeWrapperArgs[@]}" \
       --add-flags $out/share/vintagestory/Vintagestory.dll

     makeWrapper ${lib.getExe dotnet-runtime_8} $out/bin/vintagestory-server "''${makeWrapperArgs[@]}" \
       --add-flags $out/share/vintagestory/VintagestoryServer.dll
   '';
   ```
