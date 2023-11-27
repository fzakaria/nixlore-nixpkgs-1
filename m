From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/maubot: init
Date: Mon, 27 Nov 2023 13:58:18 +0000
Message-ID: <265368.rc1406201344@nixpkgs.nixlore.dev>
In-Reply-To: <265368.patch.352d3a3ad934@nixpkgs.nixlore.dev>
References: <265368@nixpkgs.nixlore.dev> <265368.patch.352d3a3ad934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265368#discussion_r1406201344
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/maubot/plugins/default.nix b/pkgs/tools/networking/maubot/plugins/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +let
> +  # pname: plugin id (example: xyz.maubot.echo)
> +  # version: plugin version
> +  # other attributes are passed directly to stdenv.mkDerivation (you at least need src)
> +  buildMaubotPlugin = attrs@{ version, pname, base_config ? null, ... }:
> +    stdenvNoCC.mkDerivation (builtins.removeAttrs attrs [ "base_config" ] // {
> +      pluginName = "${pname}-v${version}.mbp";
> +      nativeBuildInputs = attrs.nativeBuildInputs or [ ] ++ [

For peace of mind:

```suggestion
      nativeBuildInputs = (attrs.nativeBuildInputs or [ ]) ++ [
```
