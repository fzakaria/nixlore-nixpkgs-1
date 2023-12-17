From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: add freecad-wayland to fix native wayland
Date: Sun, 17 Dec 2023 22:33:04 +0000
Message-ID: <270176.rc1429293694@nixpkgs.nixlore.dev>
In-Reply-To: <270176@nixpkgs.nixlore.dev>
References: <270176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270176#discussion_r1429293694
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/freecad/default.nix b/pkgs/applications/graphics/freecad/default.nix
> @@ -140,7 +143,7 @@ stdenv.mkDerivation (finalAttrs: {
>    qtWrapperArgs = [
>      "--set COIN_GL_NO_CURRENT_CONTEXT_CHECK 1"
>      "--prefix PATH : ${libredwg}/bin"
> -    "--set QT_QPA_PLATFORM xcb"
> +    (lib.optional (!withWayland) "--set QT_QPA_PLATFORM xcb")
>    ];

Nitty:

```suggestion
  ] ++ lib.optionals (!withWayland) [ "--set QT_QPA_PLATFORM xcb" ];
```
