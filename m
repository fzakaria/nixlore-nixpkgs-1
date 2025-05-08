From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/misc/nixpkgs add setting nixpkgs.config.allowUnfreePackages = ["list" "of" "packages"]
Date: Thu, 08 May 2025 10:08:57 +0000
Message-ID: <396595.rc2079405059@nixpkgs.nixlore.dev>
In-Reply-To: <396595.patch.a3c9221d642d@nixpkgs.nixlore.dev>
References: <396595@nixpkgs.nixlore.dev> <396595.patch.a3c9221d642d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396595#discussion_r2079405059
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -113,6 +113,23 @@ let
> [...]
> +    allowUnfreePackages = lib.mkOption {
> +      type = with lib.types; listOf str;
> +      default = [ ];
> +      example = [ "ut1999" ];
> +      description = ''
> +        Allows specific unfree packages to be used.
> +
> +        This option overrides `nixpkgs.config.allowUnfreePredicate`with a function that permits the listed package names.

Add missing blank space

```suggestion
        This option overrides `nixpkgs.config.allowUnfreePredicate` with a function that permits the listed package names.
```
