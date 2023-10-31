From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dolibarr: add package option
Date: Tue, 31 Oct 2023 22:49:55 +0000
Message-ID: <264661.rc1378232979@nixpkgs.nixlore.dev>
In-Reply-To: <264661.patch.7a363cef5fde@nixpkgs.nixlore.dev>
References: <264661@nixpkgs.nixlore.dev> <264661.patch.7a363cef5fde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264661#discussion_r1378232979
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dolibarr.nix b/nixos/modules/services/web-apps/dolibarr.nix
> @@ -50,6 +50,16 @@ in
> [...]
> +      default = pkgs.dolibarr;
> +      defaultText = literalExpression "pkgs.dolibarr";
> +      example = literalExpression "unstable.dolibarr";
> +      description = lib.mdDoc ''
> +        Dolibarr package to use.
> +      '';
> +    };
> +

We have a neat shorthand for this that's a bit underused at the moment, but we're trying to migrate towards using it almost everywhere.

```suggestion
    package = mkPackageOptionMD pkgs "dolibarr" { };
```

Remember to add it to the `inherit` list up at the top
