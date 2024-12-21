From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anydesk: add missing dependencies
Date: Sat, 21 Dec 2024 14:51:39 +0000
Message-ID: <366250.rc1894641628@nixpkgs.nixlore.dev>
In-Reply-To: <366250.rc1894596221@nixpkgs.nixlore.dev>
References: <366250@nixpkgs.nixlore.dev> <366250.rc1894596221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366250#discussion_r1894641628
X-GitHub-Login: JarvisCraft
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

> we cannot ensure that that theme is always installed right?

Tested with a non-existent theme name: in this case GTK will falls back to the  default theme, so it does not seem to be a problem (if it ever occurs)
