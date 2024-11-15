From: "iynaix" <iynaix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] realcugan-ncnn-vulkan: init at 20220728
Date: Fri, 15 Nov 2024 00:48:20 +0000
Message-ID: <295212.rc1843055053@nixpkgs.nixlore.dev>
In-Reply-To: <295212.rc1842672577@nixpkgs.nixlore.dev>
References: <295212@nixpkgs.nixlore.dev> <295212.rc1842672577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295212#discussion_r1843055053
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/realcugan-ncnn-vulkan/package.nix b/pkgs/by-name/re/realcugan-ncnn-vulkan/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    mkdir -p $out/bin $out/share
> +    cp realcugan-ncnn-vulkan $out/bin/
> +
> +    cp -r ${models}/models-{nose,pro,se} $out/share
> +  '';
> +
> +  postFixup = ''
> +    patchelf $out/bin/realcugan-ncnn-vulkan --add-needed libvulkan.so

I've built and tested the package, no longer seems to need the patchelf to run
