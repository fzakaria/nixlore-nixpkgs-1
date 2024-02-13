From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hyprland, vesktop, gtkclipblock: avoid gcc13 stdenv
Date: Tue, 13 Feb 2024 19:31:03 +0000
Message-ID: <288481.rc1488477645@nixpkgs.nixlore.dev>
In-Reply-To: <288481.patch.95d4a838c8a2@nixpkgs.nixlore.dev>
References: <288481@nixpkgs.nixlore.dev> <288481.patch.95d4a838c8a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288481#discussion_r1488477645
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8965,7 +8960,7 @@ with pkgs;
>  
>    gtdialog = callPackage ../development/libraries/gtdialog { };
>  
> -  gtkclipblock = callPackage ../by-name/gt/gtkclipblock/package.nix { stdenv = gcc13Stdenv; };
> +  gtkclipblock = callPackage ../by-name/gt/gtkclipblock/package.nix { };

by-name entries are not allowed with empty overrides, see by-name CI check
