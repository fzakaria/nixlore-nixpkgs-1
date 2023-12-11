From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minetest: 5.7.0 -> 5.8.0, cleanup
Date: Mon, 11 Dec 2023 21:18:56 +0000
Message-ID: <273557.rc1423137781@nixpkgs.nixlore.dev>
In-Reply-To: <273557.patch.07552eb817a2@nixpkgs.nixlore.dev>
References: <273557@nixpkgs.nixlore.dev> <273557.patch.07552eb817a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273557#discussion_r1423137781
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/minetest/default.nix b/pkgs/games/minetest/default.nix
> @@ -38,106 +38,102 @@
> [...]
> +    # ...but make it clear that this is a nix package
> +    (lib.cmakeFeature "VERSION_EXTRA" "NixOS")
> +
> +    # Remove when https://github.com/NixOS/nixpkgs/issues/144170 is fixed
> +    (lib.cmakeFeature "CMAKE_INSTALL_BINDIR" "bin")
> +    (lib.cmakeFeature "CMAKE_INSTALL_DATADIR" "share")
> +    (lib.cmakeFeature "CMAKE_INSTALL_DOCDIR" "share/doc")
> +    (lib.cmakeFeature "CMAKE_INSTALL_DOCDIR" "share/doc")

This outputs docs to `share/doc/` directly, so we get eg `share/doc/README.md`. We'll want to set the value to `share/doc/minetest` or `share/doc/${finalAttrs.pname}`.
