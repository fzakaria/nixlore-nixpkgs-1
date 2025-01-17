From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] linuxPackages: use pname and version instead of name
Date: Fri, 17 Jan 2025 12:42:50 +0000
Message-ID: <365953.rc1920138249@nixpkgs.nixlore.dev>
In-Reply-To: <365953.patch.882ffd7ebcf1@nixpkgs.nixlore.dev>
References: <365953@nixpkgs.nixlore.dev> <365953.patch.882ffd7ebcf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365953#discussion_r1920138249
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/broadcom-sta/default.nix b/pkgs/os-specific/linux/broadcom-sta/default.nix
> @@ -55,7 +55,8 @@ let
>    ];
>  in
>  stdenv.mkDerivation {
> -  name = "broadcom-sta-${version}-${kernel.version}";

With kernel modules in particular, it's _really_ useful to have the particular kernel version be part of their name so you can see from the failing derivation itself what kernel version they failed against.
