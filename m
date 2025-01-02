From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcl-8_5: fix build
Date: Thu, 02 Jan 2025 16:41:04 +0000
Message-ID: <369404.rc1901059714@nixpkgs.nixlore.dev>
In-Reply-To: <369404.patch.1ad0b5e4b56d@nixpkgs.nixlore.dev>
References: <369404@nixpkgs.nixlore.dev> <369404.patch.1ad0b5e4b56d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369404#discussion_r1901059714
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/tcl/generic.nix b/pkgs/development/interpreters/tcl/generic.nix
> @@ -61,6 +61,8 @@ let
>          "--enable-man-symlinks"
>          # Don't install tzdata because NixOS already has a more up-to-date copy.
>          "--with-tzdata=no"
> +        # configure check broke due to GCC 14
> +        "ac_cv_header_stdc=yes"

`lib.versionOlder version "9.0"` applies it also to 8.6, use `lib.versionOlder version "8.6"` instead
