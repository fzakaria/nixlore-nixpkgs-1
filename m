From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickshell: init at 0.1.0
Date: Fri, 13 Jun 2025 04:58:39 +0000
Message-ID: <416311.rc2144205220@nixpkgs.nixlore.dev>
In-Reply-To: <416311.rc2144152668@nixpkgs.nixlore.dev>
References: <416311@nixpkgs.nixlore.dev> <416311.rc2144152668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416311#discussion_r2144205220
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quickshell/package.nix b/pkgs/by-name/qu/quickshell/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +    qt6.qtbase
> +    qt6.qtdeclarative
> +    qt6.qtsvg
> +    qt6.qtwayland
> +    wayland
> +    libdrm
> +    libgbm
> +    breakpad

The above documentation has stated that clearly. FWIW, if you are cross compiling x86_64 -> aarch64, `nativeBuildInputs` includes packages that run on `x86_64`, including their libraries, and `buildInputs` includes packages that will run on `aarch64`.

If you are not sure, please set `strictDeps = true;`, and it will not try to mix the two.
