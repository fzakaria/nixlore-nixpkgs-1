From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rsdkv5: init at 8278952
Date: Thu, 31 Oct 2024 13:40:23 +0000
Message-ID: <308191.rc1824482320@nixpkgs.nixlore.dev>
In-Reply-To: <308191.patch.f2a0a5d41e8f@nixpkgs.nixlore.dev>
References: <308191@nixpkgs.nixlore.dev> <308191.patch.f2a0a5d41e8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308191#discussion_r1824482320
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rs/rsdkv5/package.nix b/pkgs/by-name/rs/rsdkv5/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  buildInputs = [ glew glfw libtheora portaudio libogg zlib SDL2 libXcursor libXext libXScrnSaver libXrandr libXi libXfixes ];
> +
> +  makeFlags = [ "AUTOBUILD=1" ];
> +
> +  installPhase = ''
> +    mkdir -p $out/share $out/bin
> +    cp -r bin/Linux/OGL $out/share/rsdkv5
> +    ln -s $out/share/rsdkv5/RSDKv5U $out/bin/

```suggestion
    runHook preInstall
    mkdir -p $out/share $out/bin
    cp -r bin/Linux/OGL $out/share/rsdkv5
    ln -s $out/share/rsdkv5/RSDKv5U $out/bin/
    runHook postInstall
```
