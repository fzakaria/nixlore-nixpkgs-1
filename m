From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixfmt-tree: init
Date: Mon, 03 Mar 2025 18:09:14 +0000
Message-ID: <384857.rc1977959034@nixpkgs.nixlore.dev>
In-Reply-To: <384857.patch.82ab779a5413@nixpkgs.nixlore.dev>
References: <384857@nixpkgs.nixlore.dev> <384857.patch.82ab779a5413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384857#discussion_r1977959034
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixfmt-tree/package.nix b/pkgs/by-name/ni/nixfmt-tree/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +  buildEnv,
> +  makeWrapper,
> +  writers,
> +  treefmt2,
> +  nixfmt-rfc-style,
> +  nixfmt-tree,
> +
> +  settings ? {

Way beyond scope for this PR, but would it make sense down the line to consider using `evalModules` to configure `settings`?

That way the default config could be partially overridden or extended using the module system.

Something like:

```nix
{
  lib,
  formats,
  # ...
  settings ? { },
}:
let
  defaults = {
    # ...
  };
  settingsFormat = formats.toml { };
  configuration = lib.evalModules {
    modules = [
      defaults
      settings
      { freeformType = settingsFormat.type; }
    ];
  };
  settingsTOML = settingsFormat.generate "treefmt.toml" configuration.config;
in
```
