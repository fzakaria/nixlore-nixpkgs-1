From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unibear: init at 0.4.2
Date: Mon, 02 Jun 2025 12:25:10 +0000
Message-ID: <413207.rc2120990840@nixpkgs.nixlore.dev>
In-Reply-To: <413207.rc2120892052@nixpkgs.nixlore.dev>
References: <413207@nixpkgs.nixlore.dev> <413207.rc2120892052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413207#discussion_r2120990840
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unibear/package.nix b/pkgs/by-name/un/unibear/package.nix
> @@ -0,0 +1,54 @@
> +{
> +  lib,
> +  stdenvNoCC,
> +  fetchurl,
> +  nix-update-script,
> +}:
> +let
> +  os-arch =

I added the hash for `aarch64-linux` and moved it to the variables.
As of now, I commented out darwin support, since I do not have an apple machine. I will have to configure cross-compilation for darwin first, but I guess that won't happen today... But there is a nice article about how to setup building darwin derivations on linux: https://discourse.nixos.org/t/cross-build-nixos-iso-on-aarch64-darwin-x86-64-linux/59209

I removed the auto update feature, since I am not sure how it would handle out of place hashes...

And thanks for searching up the package! I will look more into it and try to find a good solution for such problems!
