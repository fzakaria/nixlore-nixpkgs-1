From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdl3-image: init at 3.2.4
Date: Mon, 03 Mar 2025 22:31:38 +0000
Message-ID: <384531.rc1978334946@nixpkgs.nixlore.dev>
In-Reply-To: <384531.patch.0773546b4603@nixpkgs.nixlore.dev>
References: <384531@nixpkgs.nixlore.dev> <384531.patch.0773546b4603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384531#discussion_r1978334946
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl3-image/package.nix b/pkgs/by-name/sd/sdl3-image/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    "-DSDLIMAGE_JPG_SHARED=OFF"
> +    # enable imageio backend
> +    "-DSDLIMAGE_BACKEND_IMAGEIO=${if enableImageIO then "ON" else "OFF"}"
> +    # enable tests
> +    "-DSDLIMAGE_TESTS=${if enableTests then "ON" else "OFF"}"
> +  ];
> +
> +  strictDeps = true;

NIT: this is usually above `nativeBuildInputs` since it affects how these are resolved
