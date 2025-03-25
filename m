From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmstudio: 0.3.11 -> 0.3.14-3
Date: Tue, 25 Mar 2025 07:39:30 +0000
Message-ID: <386864.rc2011492452@nixpkgs.nixlore.dev>
In-Reply-To: <386864.patch.6feaf10d4f4c@nixpkgs.nixlore.dev>
References: <386864@nixpkgs.nixlore.dev> <386864.patch.6feaf10d4f4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386864#discussion_r2011492452
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lm/lmstudio/linux.nix b/pkgs/by-name/lm/lmstudio/linux.nix
> @@ -28,7 +31,19 @@ appimageTools.wrapType2 {
> [...]
> +
> +    # lms cli tool
> +    install -m 755 ${appimageContents}/resources/app/.webpack/lms $out/bin/
> +
> +    ${lib.getExe patchelf} --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" \
> +    --set-rpath "${stdenv.cc.cc.lib}/lib:${stdenv.cc.cc.lib}/lib64:$out/lib:${
> +      lib.makeLibraryPath [ stdenv.cc.cc.lib ]
> +    }" $out/bin/lms

```suggestion
    patchelf --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" \
    --set-rpath "${lib.getLib stdenv.cc.cc}/lib:${lib.getLib stdenv.cc.cc}/lib64:$out/lib:${
      lib.makeLibraryPath [ (lib.getLib stdenv.cc.cc) ]
    }" $out/bin/lms
```
And remove patchelf from inputs.

(Now that I think about it again, `lib.getExe patchelf` would also be incorrect. patchelf would have needed to go in nativeBuildInputs instead)
