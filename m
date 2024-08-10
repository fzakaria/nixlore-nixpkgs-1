From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gdm: add package option
Date: Sat, 10 Aug 2024 22:35:09 +0000
Message-ID: <333437.rc1712782033@nixpkgs.nixlore.dev>
In-Reply-To: <333437.patch.2ba76c02c0e1@nixpkgs.nixlore.dev>
References: <333437@nixpkgs.nixlore.dev> <333437.patch.2ba76c02c0e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333437#discussion_r1712782033
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
> @@ -66,6 +66,8 @@ in
>  
>        enable = lib.mkEnableOption "GDM, the GNOME Display Manager";
>  
> +      package = lib.mkPackageOption pkgs [ "gnome" "gdm" ] { };

What is the point of the option? There is only a single version of GDM and if one needs a different one e.g. for testing, it is a leaf package so it can be trivially replaced with an overlay.
