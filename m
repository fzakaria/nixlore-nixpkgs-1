From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gdm: add package option
Date: Sun, 11 Aug 2024 07:18:36 +0000
Message-ID: <333437.rc1712924774@nixpkgs.nixlore.dev>
In-Reply-To: <333437.rc1712782033@nixpkgs.nixlore.dev>
References: <333437@nixpkgs.nixlore.dev> <333437.rc1712782033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333437#discussion_r1712924774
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

We are going to move `gdm` to top-level [soon](https://github.com/NixOS/nixpkgs/issues/332210#issuecomment-2267503474) :wink: 

Generally, I would say the requirements for adding a new option are:

- is it useful for day-to-day use
- it is not easily achievable by other mechanism
- does not add too much of a complexity

and this IMO only matches the last one.
