From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/alist: init
Date: Mon, 24 Mar 2025 03:19:29 +0000
Message-ID: <355716.rc2009401863@nixpkgs.nixlore.dev>
In-Reply-To: <355716.rc2009242033@nixpkgs.nixlore.dev>
References: <355716@nixpkgs.nixlore.dev> <355716.rc2009242033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355716#discussion_r2009401863
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/alist.nix b/nixos/modules/services/web-apps/alist.nix
> @@ -0,0 +1,302 @@
> [...]
> +  options = {
> +    services.alist = {
> +      enable = lib.mkEnableOption "alist, a file list program";
> +      debug = lib.mkEnableOption "debug mode of alist";
> +
> +      user = lib.mkOption {
> +        type = lib.types.nullOr lib.types.str;
> +        default = null;

I followed [@pluiedev's suggestion](https://github.com/NixOS/nixpkgs/pull/305538#discussion_r1597711596) for setting the user in this module — setting the default to null and creating the user only when it's not null. I’ve been using this pattern in all my modules where DynamicUser isn’t an option. Just wondering, is there a specific reason we shouldn’t do it this way?
