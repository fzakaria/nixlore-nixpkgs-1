From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Wed, 06 Aug 2025 19:20:58 +0000
Message-ID: <380691.rc2258067211@nixpkgs.nixlore.dev>
In-Reply-To: <380691.patch.2f2d097fb63c@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev> <380691.patch.2f2d097fb63c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#discussion_r2258067211
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/utils/parse-generated.nix b/pkgs/applications/editors/vim/plugins/utils/parse-generated.nix
> @@ -0,0 +1,40 @@
> [...]
> +    else
> +      { license = lib.licensesSpdx.${license}; };
> +in
> +builtins.mapAttrs (
> +  pname: plugin:
> +  assert lib.assertMsg (!(luaPackages ? ${pname})) ''
> +    This package is already packaged in luaPackages, please use it instead.
> +    (just add the package name to the end of overrides.nix)

This advice is outdated now, since we restructured the vim plugins directory.

EDIT: see https://github.com/NixOS/nixpkgs/pull/380691#discussion_r2258082194
