From: "iynaix" <iynaix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] realesrgan-ncnn-vulkan: fix build failure
Date: Fri, 08 Mar 2024 16:25:52 +0000
Message-ID: <294207.rc1517949532@nixpkgs.nixlore.dev>
In-Reply-To: <294207.rc1517827816@nixpkgs.nixlore.dev>
References: <294207@nixpkgs.nixlore.dev> <294207.rc1517827816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294207#discussion_r1517949532
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/realesrgan-ncnn-vulkan/default.nix b/pkgs/tools/graphics/realesrgan-ncnn-vulkan/default.nix
> @@ -50,15 +51,19 @@ stdenv.mkDerivation rec {
>  
>    installPhase = ''
>      mkdir -p $out/bin $out/share
> +
>      cp realesrgan-ncnn-vulkan $out/bin/
> +    wrapProgram $out/bin/realesrgan-ncnn-vulkan \
> +      --prefix LD_LIBRARY_PATH ':' "${lib.makeLibraryPath [ vulkan-loader ]}"

Ok, I've edited it to use patchelf. It runs fine, but I'm not sure if this is the correct way of using patchelf.
