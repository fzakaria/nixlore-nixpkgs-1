From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-bg: init at unstable-2023-10-10
Date: Thu, 04 Jan 2024 20:56:24 +0000
Message-ID: <266687.rc1442245323@nixpkgs.nixlore.dev>
In-Reply-To: <266687.rc1436632462@nixpkgs.nixlore.dev>
References: <266687@nixpkgs.nixlore.dev> <266687.rc1436632462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266687#discussion_r1442245323
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-bg/package.nix b/pkgs/by-name/co/cosmic-bg/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    "--set"
> +    "bin-src"
> +    "target/${rust.lib.toRustTargetSpecShort stdenv.hostPlatform}/release/cosmic-bg"
> +  ];
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/cosmic-bg \
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [wayland]}"

dlopened is used by iced/winit's wayland-dlopen feature, which is on by default, and the crate is itself a transitive dependency of cosmic-bg.
