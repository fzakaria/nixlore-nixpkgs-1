From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] telegram-desktop: port derivation improvements from kotatogram-desktop
Date: Thu, 31 Oct 2024 19:53:05 +0000
Message-ID: <352359.rc1825091449@nixpkgs.nixlore.dev>
In-Reply-To: <352359.rc1825064270@nixpkgs.nixlore.dev>
References: <352359@nixpkgs.nixlore.dev> <352359.rc1825064270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352359#discussion_r1825091449
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
> @@ -54,36 +56,50 @@ stdenv.mkDerivation {
>      })
>    ];
>  
> +  postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
> +    substituteInPlace src/modules/desktop_capture/linux/wayland/egl_dmabuf.cc \
> +      --replace '"libEGL.so.1"' '"${libGL}/lib/libEGL.so.1"' \

Are you sure? libglvnd seem to have no lib output.
