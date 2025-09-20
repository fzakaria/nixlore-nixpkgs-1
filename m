From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/firewalld: init
Date: Sat, 20 Sep 2025 05:34:50 +0000
Message-ID: <398587.rc2365335378@nixpkgs.nixlore.dev>
In-Reply-To: <398587.rc2347239290@nixpkgs.nixlore.dev>
References: <398587@nixpkgs.nixlore.dev> <398587.rc2347239290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398587#discussion_r2365335378
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewalld/service.nix b/nixos/modules/services/networking/firewalld/service.nix
> @@ -0,0 +1,121 @@
> [...]
> +
> +  config = lib.mkIf cfg.enable {
> +    environment.etc = lib.mapAttrs' (
> +      name: value:
> +      lib.nameValuePair "firewalld/services/${name}.xml" {
> +        source = format.generate "firewalld-service-${name}.xml" {
> +          service = filterNullAttrs (
> +            lib.mergeAttrsList [

Shadowing won't happen here, as there are no overlapping attributes.
