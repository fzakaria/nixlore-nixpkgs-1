From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ibus-table-chinese: Fix missing share/ibus-table
Date: Sun, 23 Mar 2025 13:42:34 +0000
Message-ID: <392193.rc2009120558@nixpkgs.nixlore.dev>
In-Reply-To: <392193.patch.478e3d6656e0@nixpkgs.nixlore.dev>
References: <392193@nixpkgs.nixlore.dev> <392193.patch.478e3d6656e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392193#discussion_r2009120558
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-table-chinese/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-table-chinese/default.nix
> @@ -66,6 +66,11 @@ stdenv.mkDerivation {
> [...]
> +  # Fix missing share/ibus-table, see https://github.com/NixOS/nixpkgs/issues/392191
> +  postInstall = ''
> +    cp -r /build/source/share/ibus-table $out/share
> +  '';
> +
>    postFixup = ''
>      rm -rf $HOME
>    '';

This and `preBuild` can be replaced with `writableTmpDirAsHomeHook`
