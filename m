From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] vtk: 9.2.6 -> 9.4.2
Date: Tue, 20 May 2025 07:27:06 +0000
Message-ID: <407910.rc2097190543@nixpkgs.nixlore.dev>
In-Reply-To: <407910@nixpkgs.nixlore.dev>
References: <407910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407910#discussion_r2097190543
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixGLMesaHook/package.nix b/pkgs/by-name/ni/nixGLMesaHook/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    name = "nixGLMesaHook";
> +
> +    substitutions = {
> +      libgl_driver_path = "${lib.makeSearchPathOutput "lib" "lib/dri" mesa-drivers}";
> +      ld_library_path = "${lib.makeLibraryPath mesa-drivers}:${glxindirect}/lib";
> +      egl_vendor_dir = "${mesa}/share/glvnd/egl_vendor.d";
> +    };
> +  } ./nixgl-mesa-hook.sh

What is happening here and why is `mesa.llvmpipeHook` not sufficent?
