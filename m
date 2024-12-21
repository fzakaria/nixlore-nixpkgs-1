From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anydesk: add missing dependencies
Date: Sat, 21 Dec 2024 11:18:47 +0000
Message-ID: <366250.rc1894605032@nixpkgs.nixlore.dev>
In-Reply-To: <366250.rc1894596221@nixpkgs.nixlore.dev>
References: <366250@nixpkgs.nixlore.dev> <366250.rc1894596221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366250#discussion_r1894605032
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anydesk/package.nix b/pkgs/by-name/an/anydesk/package.nix
> @@ -123,7 +129,8 @@ stdenv.mkDerivation (finalAttrs: {
>            lsb-release
>            pciutils
>          ]
> -      }
> +      } \
> +      --prefix GDK_BACKEND : x11

If I'm not mistaken it ships with `gtk3`, or with some very common dependency that the user most likely already has, not sure how to check it. Even if the theme is not found (eg. if I set `GTK_THEME=foobar`, it will fall back to an existing theme, Adwaita for me), For reference, another package setting `GTK_THEME`: https://github.com/NixOS/nixpkgs/blob/b5fce003f4f16f8409703cb140656da75015bb99/pkgs/applications/networking/remote/vmware-horizon-client/default.nix#L30
