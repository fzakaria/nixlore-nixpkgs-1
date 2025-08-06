From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Wed, 06 Aug 2025 19:28:48 +0000
Message-ID: <380691.rc2258082194@nixpkgs.nixlore.dev>
In-Reply-To: <380691.patch.2f2d097fb63c@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev> <380691.patch.2f2d097fb63c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#discussion_r2258082194
X-GitHub-Login: khaneliman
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

```suggestion
    (just add the package name to the list in `luaPackagePlugins.nix`)
```
