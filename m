From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goocanvas: unbreak GCC 14, modernize
Date: Mon, 31 Mar 2025 00:06:33 +0000
Message-ID: <394462.rc2020291551@nixpkgs.nixlore.dev>
In-Reply-To: <394462.rc2020286945@nixpkgs.nixlore.dev>
References: <394462@nixpkgs.nixlore.dev> <394462.rc2020286945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394462#discussion_r2020291551
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/goocanvas/default.nix b/pkgs/development/libraries/goocanvas/default.nix
> @@ -25,9 +25,11 @@ stdenv.mkDerivation rec {
> [...]
>    ];
>  
> +  env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
> +
>    passthru = {
>      updateScript = gnome.updateScript {
> -      packageName = pname;
> +      packageName = "goocanvas";

referencing pname is discouraged, see #277994
