From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libfprint-2-tod1-elan: init at 0.0.8
Date: Tue, 31 Oct 2023 23:52:25 +0000
Message-ID: <264410.rc1378265855@nixpkgs.nixlore.dev>
In-Reply-To: <264410.patch.f8e7a64bfb8b@nixpkgs.nixlore.dev>
References: <264410@nixpkgs.nixlore.dev> <264410.patch.f8e7a64bfb8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264410#discussion_r1378265855
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfprint-2-tod1-elan/default.nix b/pkgs/development/libraries/libfprint-2-tod1-elan/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +      --set-rpath ${lib.makeLibraryPath [ libfprint-tod openssl]} \
> +      libfprint-2-tod1-elan.so
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p "$out/lib/libfprint-2/tod-1/"
> +    cp libfprint-2-tod1-elan.so "$out/lib/libfprint-2/tod-1/"
> +  '';

- Added some missing `runHook`s
- Maybe `version` could be reused here to make maintenance burden ever so slightly less? You'll have to mark the entire thing as `rec` or use `(finalAttrs: {`.
- used `install` for combining the directory creation and moving of files

```suggestion
  buildPhase = ''
    runHook preBuild
    
    unzip libfprint-2-tod1-elan_${version}_Ubuntu22.04.zip
    patchelf \
      --set-rpath ${lib.makeLibraryPath [ libfprint-tod openssl ]} \
      libfprint-2-tod1-elan.so
      
    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall
    install -Dm444 libfprint-2-tod1-elan.so -t "$out/lib/libfprint-2/tod-1/"
    runHook postInstall
  '';
```
