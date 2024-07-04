From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stardust-xr-server: init at 0.44.1
Date: Thu, 04 Jul 2024 05:09:38 +0000
Message-ID: <324375.rc1665127063@nixpkgs.nixlore.dev>
In-Reply-To: <324375.patch.adc862328fc8@nixpkgs.nixlore.dev>
References: <324375@nixpkgs.nixlore.dev> <324375.patch.adc862328fc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324375#discussion_r1665127063
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stardust-xr-server/package.nix b/pkgs/by-name/st/stardust-xr-server/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +    libGL
> +    mesa
> +    xorg.libX11
> +    fontconfig
> +    libxkbcommon
> +  ];
> +
> +  LIBCLANG_PATH = "${libclang.lib}/lib";

Try `rustPlatform.bindgenHook` (add to `nativeBuildInputs`), if that works remove all things with `clang`.
