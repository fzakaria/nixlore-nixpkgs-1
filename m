From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lact: 0.6.0 -> 0.7.4
Date: Sat, 18 Jan 2025 23:43:05 +0000
Message-ID: <374771.rc1921278954@nixpkgs.nixlore.dev>
In-Reply-To: <374771.patch.afb5559dbfca@nixpkgs.nixlore.dev>
References: <374771@nixpkgs.nixlore.dev> <374771.patch.afb5559dbfca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374771#discussion_r1921278954
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lact/package.nix b/pkgs/by-name/la/lact/package.nix
> @@ -63,11 +66,23 @@ rustPlatform.buildRustPackage rec {
> [...]
> -      lib.makeLibraryPath [ vulkan-loader ]
> +    patchelf $out/bin/.lact-wrapped \
> +    --add-needed ${vulkan-loader}/lib/libvulkan.so \
> +    --add-needed ${libdrm}/lib/libdrm.so \
> +    --add-needed ${libdrm}/lib/libdrm_intel.so \
> +    --add-needed ${libdrm}/lib/libdrm_amdgpu.so \
> +    --add-needed ${libdrm}/lib/libdrm_radeon.so \
> +    --add-needed ${libdrm}/lib/libdrm_nouveau.so \

Just add a needed for libdrm.so (like I had for libvulkan.so before) and add it to the library path.

These do not make sense to declare here; they're loaded at runtime.
