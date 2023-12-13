From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-sddm-corners: Add missing qtgraphicaleffects dependency.
Date: Wed, 13 Dec 2023 03:23:47 +0000
Message-ID: <273514.rc1424804789@nixpkgs.nixlore.dev>
In-Reply-To: <273514.patch.bb0e48d35f17@nixpkgs.nixlore.dev>
References: <273514@nixpkgs.nixlore.dev> <273514.patch.bb0e48d35f17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273514#discussion_r1424804789
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/catppuccin-sddm-corners/default.nix b/pkgs/data/themes/catppuccin-sddm-corners/default.nix
> @@ -14,8 +15,14 @@ stdenvNoCC.mkDerivation {
> [...]
> +  # Might also need qt-svg, qt-quickcontrols2
> +  propagatedBuildInputs = [
> +    plasma5Packages.qtgraphicaleffects
> +  ];
> +
>    dontConfigure = true;
> -  dontBuild = true;
> +  #dontBuild = true;

assuming the postFixup doesn't trigger with dontBuild = true? if so.. remove dont comment
