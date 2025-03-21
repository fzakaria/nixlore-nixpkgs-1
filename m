From: "scarlet-storm" <scarlet-storm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hplip: fix plugin fetch
Date: Fri, 21 Mar 2025 13:29:26 +0000
Message-ID: <391529.rc2007583770@nixpkgs.nixlore.dev>
In-Reply-To: <391529.rc2007441175@nixpkgs.nixlore.dev>
References: <391529@nixpkgs.nixlore.dev> <391529.rc2007441175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391529#discussion_r2007583770
X-GitHub-Login: scarlet-storm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hp/hplip/package.nix b/pkgs/by-name/hp/hplip/package.nix
> @@ -45,6 +45,10 @@ let
>    plugin = fetchurl {
>      url = "https://developers.hp.com/sites/default/files/${pname}-${version}-plugin.run";
>      hash = "sha256-Hzxr3SVmGoouGBU2VdbwbwKMHZwwjWnI7P13Z6LQxao=";
> +    curlOptsList = [

I was thinking something along the lines of this, It would also allow the plugin derivation to be accessible via (hplipWithPlugin.passthru.plugin)
```
{
  ...
  withPlugin ? false,
  pluginSrc ? null
}:
{
  plugin = if builtins.isNull pluginSrc then (fetchurl { ... }) else pluginSrc;
  passthru = lib.optionalAttrs withPlugin { inherit plugin };
}
```
Maybe let's skip it, since it's complicated, or maybe someone more experienced with nixpkgs can help
