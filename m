From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad-unstable: b7b64d959f -> 59575c19d8
Date: Sat, 24 Aug 2024 08:15:07 +0000
Message-ID: <335314.rc1729796697@nixpkgs.nixlore.dev>
In-Reply-To: <335314.rc1724074518@nixpkgs.nixlore.dev>
References: <335314@nixpkgs.nixlore.dev> <335314.rc1724074518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335314#discussion_r1729796697
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
> @@ -185,7 +189,8 @@ stdenv.mkDerivation rec {
>    HOME = "$TMP";
>  
>    # debug builds fail all but the python test
> -  doInstallCheck = !(debug);
> +  doCheck = (stable || testing);
> +  doInstallCheck = !debug && (stable || testing);

Yeah, that's challenging. I find it can be helpful to get an interactive environment that's similar to the sandbox: https://wiki.nixos.org/wiki/Nixpkgs/Create_and_debug_packages#Using_nix-shell_for_package_development. That might help you?
