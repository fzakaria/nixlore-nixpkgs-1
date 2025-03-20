From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/config/sysfs: init module
Date: Thu, 20 Mar 2025 09:57:11 +0000
Message-ID: <391329.rc2005218986@nixpkgs.nixlore.dev>
In-Reply-To: <391329.rc2005201125@nixpkgs.nixlore.dev>
References: <391329@nixpkgs.nixlore.dev> <391329.rc2005201125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391329#discussion_r2005218986
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/sysfs.nix b/nixos/modules/config/sysfs.nix
> @@ -0,0 +1,192 @@
> [...]
> +  );
> +in
> +{
> +  options = {
> +    boot.kernel.sysfs = lib.mkOption {
> +      type = lib.types.submodule {
> +        freeformType = lib.types.attrsOf sysfsAttrs // {
> +          description = "nested attribute set of null or sysfs attribute values";

The description is usually generated automatically, but due to the nesting this would lead to an infinite recursion. I therefore override the `description` attribute and describe the type manually.

This description is included in the generated option documentation.
