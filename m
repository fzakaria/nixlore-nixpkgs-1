From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal: support cross compilation
Date: Thu, 26 Sep 2024 16:41:23 +0000
Message-ID: <342669.rc1777430671@nixpkgs.nixlore.dev>
In-Reply-To: <342669.patch.eb4fbff60a82@nixpkgs.nixlore.dev>
References: <342669@nixpkgs.nixlore.dev> <342669.patch.eb4fbff60a82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342669#discussion_r1777430671
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xdg-desktop-portal/default.nix b/pkgs/development/libraries/xdg-desktop-portal/default.nix
> @@ -117,8 +123,12 @@ stdenv.mkDerivation (finalAttrs: {
>      (lib.mesonEnable "systemd" enableSystemd)
>    ] ++ lib.optionals (!enableGeoLocation) [
>      "-Dgeoclue=disabled"
> +  ] ++ lib.optionals (!finalAttrs.finalPackage.doCheck) [
> +    "-Dpytest=disabled"
>    ];
>  
> +  strictDeps = true;

Needs `bash` in `buildInputs` for `/nix/store/yhvp35igng81yi7gd08h6q73nvm4yvrp-xdg-desktop-portal-1.18.4-installedTests/libexec/installed-tests/xdg-desktop-portal/test-document-fuse.sh` shebang

Remember to use [diffing](https://github.com/Artturin/diffing) when enabling `strictDeps`
