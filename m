From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] v4l2-to-ndi: init at 0-unstable-2022-09-14
Date: Sat, 09 Nov 2024 13:38:29 +0000
Message-ID: <279586.rc1835368731@nixpkgs.nixlore.dev>
In-Reply-To: <279586.patch.7c9ed8196298@nixpkgs.nixlore.dev>
References: <279586@nixpkgs.nixlore.dev> <279586.patch.7c9ed8196298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279586#discussion_r1835368731
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/v4/v4l2-to-ndi/package.nix b/pkgs/by-name/v4/v4l2-to-ndi/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  buildPhase = ''
> +    mkdir build
> +    g++ -std=c++14 -pthread  -Wl,--allow-shlib-undefined -Wl,--as-needed \
> +    -I'NDI SDK for Linux'/include/ \
> +    -Iinclude/ \
> +    -L'NDI SDK for Linux'/lib/x86_64-linux-gnu \
> +    -o build/v4l2ndi main.cpp PixelFormatConverter.cpp -lndi -ldl
> +  '';

```suggestion
  buildPhase = ''
    runHook preBuild
    mkdir build
    g++ -std=c++14 -pthread  -Wl,--allow-shlib-undefined -Wl,--as-needed \
    -I'NDI SDK for Linux'/include/ \
    -Iinclude/ \
    -L'NDI SDK for Linux'/lib/x86_64-linux-gnu \
    -o build/v4l2ndi main.cpp PixelFormatConverter.cpp -lndi -ldl
    runHook postBuild
  '';
```
