From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] river: 0.3.2 -> 0.3.3
Date: Tue, 18 Jun 2024 05:45:59 +0000
Message-ID: <320206.rc1643841022@nixpkgs.nixlore.dev>
In-Reply-To: <320206.rc1641784920@nixpkgs.nixlore.dev>
References: <320206@nixpkgs.nixlore.dev> <320206.rc1641784920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320206#discussion_r1643841022
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/river/package.nix b/pkgs/by-name/ri/river/package.nix
> @@ -15,14 +15,14 @@
>  , wayland-protocols
>  , wlroots_0_17
>  , xwayland
> -, zig_0_12
> +, zig_0_13

follow the link I've provided 

specifically this

> So instead it is preferable to use the same generic parameter name libbar and override its value in [pkgs/top-level/all-packages.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix):
> 
> {
>   libfoo = callPackage ../by-name/so/some-package/package.nix {
>     libbar = libbar_2;
>   };
> }

normally by-name packages are not listed in all-packages.nix, but for such overrides they can be added to all-packages.nix
