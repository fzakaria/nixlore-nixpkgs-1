From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rutabaga_gfx: fix build on Darwin
Date: Mon, 25 Mar 2024 12:53:29 +0000
Message-ID: <298441.rc1537548605@nixpkgs.nixlore.dev>
In-Reply-To: <298441.rc1537348719@nixpkgs.nixlore.dev>
References: <298441@nixpkgs.nixlore.dev> <298441.rc1537348719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298441#discussion_r1537548605
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gfxstream/default.nix b/pkgs/development/libraries/gfxstream/default.nix
> @@ -12,14 +12,45 @@ stdenv.mkDerivation {
> [...]
> +    substituteInPlace meson.build \
> +      --replace-fail "project('gfxstream_backend', 'cpp', 'c'" "project('gfxstream_backend', 'cpp', 'c', 'objc'"
> +  '';
> +
>    nativeBuildInputs = [ meson ninja pkg-config python3 ];
>    buildInputs = [ aemu libglvnd vulkan-headers vulkan-loader xorg.libX11 ]
> -    ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform libdrm) libdrm;
> +    ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform libdrm) libdrm

I think either way is fine.
