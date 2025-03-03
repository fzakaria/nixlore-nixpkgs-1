From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdl3-image: init at 3.2.4
Date: Mon, 03 Mar 2025 22:23:50 +0000
Message-ID: <384531.rc1978327833@nixpkgs.nixlore.dev>
In-Reply-To: <384531.patch.0773546b4603@nixpkgs.nixlore.dev>
References: <384531@nixpkgs.nixlore.dev> <384531.patch.0773546b4603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384531#discussion_r1978327833
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl3-image/package.nix b/pkgs/by-name/sd/sdl3-image/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    "-DSDLIMAGE_TIF_SHARED=OFF"
> +    "-DSDLIMAGE_PNG_SHARED=OFF"
> +    "-DSDLIMAGE_AVIF_SHARED=OFF"
> +    "-DSDLIMAGE_JPG_SHARED=OFF"
> +    # enable imageio backend
> +    "-DSDLIMAGE_BACKEND_IMAGEIO=${if enableImageIO then "ON" else "OFF"}"
> +    # enable tests
> +    "-DSDLIMAGE_TESTS=${if enableTests then "ON" else "OFF"}"

Use `lib.cmakeFlag` for these
