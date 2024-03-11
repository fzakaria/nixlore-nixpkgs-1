From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] realesrgan-ncnn-vulkan: fix build failure
Date: Mon, 11 Mar 2024 15:07:57 +0000
Message-ID: <294207.rc1519883354@nixpkgs.nixlore.dev>
In-Reply-To: <294207.patch.40754aafe949@nixpkgs.nixlore.dev>
References: <294207@nixpkgs.nixlore.dev> <294207.patch.40754aafe949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294207#discussion_r1519883354
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/realesrgan-ncnn-vulkan/default.nix b/pkgs/tools/graphics/realesrgan-ncnn-vulkan/default.nix
> @@ -50,15 +50,22 @@ stdenv.mkDerivation rec {
> [...]
>      cp realesrgan-ncnn-vulkan $out/bin/
>      cp -r ${models}/models $out/share
>    '';
>  
> +  postFixup = ''
> +    patchelf --add-rpath ${lib.makeLibraryPath [ vulkan-loader ]} \
> +      --add-needed libvulkan.so \
> +      $out/bin/realesrgan-ncnn-vulkan

```suggestion
    patchelf $out/bin/realesrgan-ncnn-vulkan --add-needed libvulkan.so
```
I think we just need this

You can check with ldd that it is drawn in.
