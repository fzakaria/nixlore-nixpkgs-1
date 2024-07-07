From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surfer: init at v0.2.0
Date: Sun, 07 Jul 2024 02:31:23 +0000
Message-ID: <324637.rc1667592609@nixpkgs.nixlore.dev>
In-Reply-To: <324637.rc1667496082@nixpkgs.nixlore.dev>
References: <324637@nixpkgs.nixlore.dev> <324637.rc1667496082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324637#discussion_r1667592609
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surfer/package.nix b/pkgs/by-name/su/surfer/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    stdenv.cc.cc.libgcc
> +  ];
> +
> +  runtimeDependencies = [
> +    openssl
> +    wayland
> +    libxkbcommon
> +    libGL

winit uses `dlopen` to open X and Wayland libraries and libGL, for better or for worse. Therefore, `runtimeDependencies` is required:

> You can also specify a `runtimeDependencies` variable which lists dependencies to be unconditionally added to rpath of all executables. This is useful for programs that use `dlopen(3)` to load libraries at runtime.

https://nixos.org/manual/nixpkgs/stable/#setup-hook-autopatchelfhook
