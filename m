From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] telegram-desktop: port derivation improvements from kotatogram-desktop
Date: Thu, 31 Oct 2024 19:26:51 +0000
Message-ID: <352359.rc1825064270@nixpkgs.nixlore.dev>
In-Reply-To: <352359.patch.3cf059eafdde@nixpkgs.nixlore.dev>
References: <352359@nixpkgs.nixlore.dev> <352359.patch.3cf059eafdde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352359#discussion_r1825064270
X-GitHub-Login: NickCao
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

```suggestion
      --replace '"libEGL.so.1"' '"${lib.getLib libGL}/lib/libEGL.so.1"' \
```
Same for the rest.
