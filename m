From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-utils: add xdg-terminal
Date: Fri, 23 Feb 2024 22:08:30 +0000
Message-ID: <290860.rc1501221685@nixpkgs.nixlore.dev>
In-Reply-To: <290860.patch.b26b1ed73919@nixpkgs.nixlore.dev>
References: <290860@nixpkgs.nixlore.dev> <290860.patch.b26b1ed73919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290860#discussion_r1501221685
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xdg-utils/default.nix b/pkgs/tools/X11/xdg-utils/default.nix
> @@ -230,6 +249,12 @@ stdenv.mkDerivation rec {
>      ./allow-forcing-portal-use.patch
>    ];
>  
> +  # enable xdg-terminal build
> +  postPatch = ''
> +    substituteInPlace scripts/Makefile.in \
> +      --replace-fail "    xdg-settings" "    xdg-settings xdg-terminal"

You want to replace https://gitlab.freedesktop.org/xdg/xdg-utils/-/blob/master/scripts/Makefile.in#L24 , right? We should probably use a patch here, otherwise we might match whatever.
