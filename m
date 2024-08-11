From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gdm: add package option
Date: Sun, 11 Aug 2024 04:05:44 +0000
Message-ID: <333437.rc1712903158@nixpkgs.nixlore.dev>
In-Reply-To: <333437.rc1712782033@nixpkgs.nixlore.dev>
References: <333437@nixpkgs.nixlore.dev> <333437.rc1712782033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333437#discussion_r1712903158
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
> @@ -66,6 +66,8 @@ in
>  
>        enable = lib.mkEnableOption "GDM, the GNOME Display Manager";
>  
> +      package = lib.mkPackageOption pkgs [ "gnome" "gdm" ] { };

I needed to test a patched version recently and once already before in the past. This just makes it easier if you need to and the option is super simple implementation-wise, so it doesn't really add any complexity to the module. 

Also note that overlays for sub-package sets are all but trivial ;)
