From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite-vss: init at 0.1.2
Date: Thu, 09 Nov 2023 15:37:50 +0000
Message-ID: <264098.rc1388186206@nixpkgs.nixlore.dev>
In-Reply-To: <264098.patch.ebafcea76683@nixpkgs.nixlore.dev>
References: <264098@nixpkgs.nixlore.dev> <264098.patch.ebafcea76683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264098#discussion_r1388186206
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqlite-vss/package.nix b/pkgs/by-name/sq/sqlite-vss/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    runHook preInstall
> +
> +    mkdir -p $out/lib
> +
> +    cp libsqlite_vector0${stdenv.hostPlatform.extensions.staticLibrary} $out/lib
> +    cp libsqlite_vss0${stdenv.hostPlatform.extensions.staticLibrary} $out/lib
> +    cp vector0${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib
> +    cp vss0${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib

This can be more easily accomplished in a single statement

```suggestion
    install -Dm444 -t "$out/lib" \
      "libsqlite_vector0${stdenv.hostPlatform.extensions.staticLibrary}" \
      "libsqlite_vss0${stdenv.hostPlatform.extensions.staticLibrary}" \
      "vector0${stdenv.hostPlatform.extensions.sharedLibrary}" \
      "vss0${stdenv.hostPlatform.extensions.sharedLibrary}"
```
