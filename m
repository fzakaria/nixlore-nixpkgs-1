From: "skeuchel" <skeuchel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: only build with valgrind if available on host platform
Date: Wed, 28 Aug 2024 22:31:37 +0000
Message-ID: <337065.rc1735356778@nixpkgs.nixlore.dev>
In-Reply-To: <337065.patch.95c997cd6a92@nixpkgs.nixlore.dev>
References: <337065@nixpkgs.nixlore.dev> <337065.patch.95c997cd6a92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337065#discussion_r1735356778
X-GitHub-Login: skeuchel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -248,13 +249,14 @@ in stdenv.mkDerivation {
> [...]
> -    valgrind-light
>      vulkan-loader
>      wayland
>      wayland-protocols
>      xcbutilkeysyms
>      xorgproto
>      zstd
> +  ] ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform valgrind-light) [

Could you turn this into an overridable boolean argument of the package? Like it was before https://github.com/NixOS/nixpkgs/pull/319047.
