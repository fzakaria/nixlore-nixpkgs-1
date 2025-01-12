From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] igir: 2.11.0 -> 3.0.2, adding support for darwin
Date: Sun, 12 Jan 2025 19:37:25 +0000
Message-ID: <372184.rc1912522437@nixpkgs.nixlore.dev>
In-Reply-To: <372184.patch.f8172fad4641@nixpkgs.nixlore.dev>
References: <372184@nixpkgs.nixlore.dev> <372184.patch.f8172fad4641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372184#discussion_r1912522437
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ig/igir/package.nix b/pkgs/by-name/ig/igir/package.nix
> @@ -2,46 +2,87 @@
> [...]
> +      -exec install_name_tool -change /opt/homebrew/opt/sdl2/lib/libSDL2-2.0.0.dylib ${SDL2}/lib/libSDL2-2.0.0.dylib {} \;
> +
> +    # Fix maxcso
> +    find $out/lib/node_modules/igir/node_modules/@emmercm/ -name maxcso -executable -type f \
> +      -exec install_name_tool -change /opt/homebrew/opt/libuv/lib/libuv.1.dylib ${libuv}/lib/libuv.1.dylib {} \;
> +    find $out/lib/node_modules/igir/node_modules/@emmercm/ -name maxcso -executable -type f \
> +      -exec install_name_tool -change /opt/homebrew/opt/lz4/lib/liblz4.1.dylib ${lz4.lib}/lib/liblz4.1.dylib {} \;
> +  '';

Can we use the [fixDarwinDylibNames](https://github.com/NixOS/nixpkgs/blob/c79c52d6ddeccbdfa7366d7cbd732d59ee33c36f/pkgs/build-support/setup-hooks/fix-darwin-dylib-names.sh#L9-L11) hook for this?

```suggestion
  nativeBuildInputs =
    lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ]
    ++ lib.optionals stdenv.hostPlatform.isDarwin [ fixDarwinDylibNames ];
```
