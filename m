From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] realcugan-ncnn-vulkan: init at 20220728
Date: Thu, 14 Nov 2024 18:01:27 +0000
Message-ID: <295212.rc1842672577@nixpkgs.nixlore.dev>
In-Reply-To: <295212.patch.fd821d104c3d@nixpkgs.nixlore.dev>
References: <295212@nixpkgs.nixlore.dev> <295212.patch.fd821d104c3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295212#discussion_r1842672577
X-GitHub-Login: FliegendeWurst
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

Needs to be conditional on isLinux
