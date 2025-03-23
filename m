From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmstudio: 0.3.11 -> 0.3.14-3
Date: Sun, 23 Mar 2025 10:03:14 +0000
Message-ID: <386864.rc2009066336@nixpkgs.nixlore.dev>
In-Reply-To: <386864.patch.6feaf10d4f4c@nixpkgs.nixlore.dev>
References: <386864@nixpkgs.nixlore.dev> <386864.patch.6feaf10d4f4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386864#discussion_r2009066336
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lm/lmstudio/linux.nix b/pkgs/by-name/lm/lmstudio/linux.nix
> @@ -28,7 +31,19 @@ appimageTools.wrapType2 {
> [...]
>      substituteInPlace $out/share/applications/lm-studio.desktop \
> -      --replace-fail 'Exec=AppRun --no-sandbox %U' 'Exec=lmstudio'
> +      --replace-fail 'Exec=AppRun --no-sandbox %U' 'Exec=lm-studio'
> +
> +    # lms cli tool
> +    install -m 755 ${appimageContents}/resources/app/.webpack/lms $out/bin/
> +
> +    ${patchelf}/bin/patchelf --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" \

```suggestion
    ${lib.getExe patchelf} --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" \
```
(is patchelf not available in the stdenv?)
