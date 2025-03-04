From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdl3-image: init at 3.2.4
Date: Tue, 04 Mar 2025 17:47:37 +0000
Message-ID: <384531.rc1979936031@nixpkgs.nixlore.dev>
In-Reply-To: <384531.patch.0773546b4603@nixpkgs.nixlore.dev>
References: <384531@nixpkgs.nixlore.dev> <384531.patch.0773546b4603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384531#discussion_r1979936031
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl3-image/package.nix b/pkgs/by-name/sd/sdl3-image/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    libtiff
> +    libwebp
> +    libavif
> +    zlib
> +    (lib.optional stdenv.hostPlatform.isDarwin darwin.apple_sdk.frameworks.Foundation)
> +  ];
> +
> +  cmakeFlags = [

Their cmake contains `SDLIMAGE_STRICT` flag that makes dependency failures a hard error, we should turn it on.
