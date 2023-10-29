From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite-vss: init at 0.1.2
Date: Sun, 29 Oct 2023 19:37:38 +0000
Message-ID: <264098.rc1375500454@nixpkgs.nixlore.dev>
In-Reply-To: <264098.patch.ebafcea76683@nixpkgs.nixlore.dev>
References: <264098@nixpkgs.nixlore.dev> <264098.patch.ebafcea76683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264098#discussion_r1375500454
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqlite-vss/package.nix b/pkgs/by-name/sq/sqlite-vss/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/lib
> +
> +    cp libsqlite_vector0${stdenv.hostPlatform.extensions.staticLibrary} $out/lib
> +    cp libsqlite_vss0${stdenv.hostPlatform.extensions.staticLibrary} $out/lib
> +    cp vector0${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib
> +    cp vss0${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib
> +  '';

Don't forget `runHook`s (see checklist): https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#new-packages

```suggestion
  installPhase = ''
    runHook preInstall
    
    install -Dm444 -t "$out/lib" \
      "libsqlite_vector0${stdenv.hostPlatform.extensions.staticLibrary}" \
      "libsqlite_vss0${stdenv.hostPlatform.extensions.staticLibrary}" \
      "vector0${stdenv.hostPlatform.extensions.sharedLibrary}" \
      "vss0${stdenv.hostPlatform.extensions.sharedLibrary}"
    
    runHook postInstall
  '';
```
