From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Fri, 14 Mar 2025 14:01:52 +0000
Message-ID: <380691.rc1995640661@nixpkgs.nixlore.dev>
In-Reply-To: <380691.r2685663052@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev> <380691.r2685663052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#discussion_r1995640661
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/parse-generated.nix b/pkgs/applications/editors/vim/plugins/parse-generated.nix
> @@ -0,0 +1,38 @@
> [...]
> +      { license = lib.licenses.agpl3Only; }
> +    else
> +      { license = lib.licensesSpdx.${license}; };
> +in
> +builtins.mapAttrs (
> +  pname: plugin:
> +  assert lib.assertMsg (!(luaPackages ? ${pname}))
> +    "This package is already packaged in luaPackages, please use it instead.\n(just add the package name to the end of overrides.nix)";

```suggestion
    ''
      This package is already packaged in luaPackages, please use it instead.
      (just add the package name to the end of overrides.nix)'';
```
