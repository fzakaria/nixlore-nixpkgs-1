From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] [24.11] Backport gnome updates/fixes
Date: Thu, 19 Dec 2024 14:54:58 +0000
Message-ID: <365374.rc1892388710@nixpkgs.nixlore.dev>
In-Reply-To: <365374.rc1888590969@nixpkgs.nixlore.dev>
References: <365374@nixpkgs.nixlore.dev> <365374.rc1888590969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365374#discussion_r1892388710
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnome-maps/package.nix b/pkgs/by-name/gn/gnome-maps/package.nix
> @@ -68,6 +69,13 @@ stdenv.mkDerivation (finalAttrs: {
>      libsoup_3
>    ];
>  
> +  mesonFlags = [
> +    "--cross-file=${writeText "crossfile.ini" ''
> +      [binaries]
> +      gjs = '${lib.getExe gjs}'

> The eval error is because of this depends on [240d44b](https://github.com/NixOS/nixpkgs/commit/240d44bc7475f47a88d0b4cdcb1da341dcf2716d).

Thanks. Cherry-picked now.
