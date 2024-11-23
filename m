From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: 4.2.3 -> 4.3.0
Date: Sat, 23 Nov 2024 02:20:26 +0000
Message-ID: <358085.rc1855012693@nixpkgs.nixlore.dev>
In-Reply-To: <358085.patch.7235e9075d7c@nixpkgs.nixlore.dev>
References: <358085@nixpkgs.nixlore.dev> <358085.patch.7235e9075d7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358085#discussion_r1855012693
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -281,7 +284,10 @@ stdenv.mkDerivation (finalAttrs: {
>        pugixml
>        python3
>        python3Packages.materialx
> +      shaderc
>        tbb
> +      vulkan-headers
> +      vulkan-loader

> This adds vulkan as a dependency and I was a bit unsure if this is needed on all platforms. If this is only needed for the linux platforms I will move the buildIput accordingly.

Darwin build is broken right now anyway, but yes Vulkan is *currently* non-Darwin only ([src](https://github.com/blender/blender/blob/v4.3.0/CMakeLists.txt#L892-L917)), but that might not be true forever.

I think it probably makes sense to add a `let vulkanSupport = !stdenv.hostPlatform.isDarwin` (I don’t feel it needs to be a param) and condition these three on that, and add an explicit `WITH_VULKAN_BACKEND` based on that.
