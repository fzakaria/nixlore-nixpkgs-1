From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mouse-actions-gui: init at 0.4.4
Date: Tue, 26 Mar 2024 23:09:49 +0000
Message-ID: <269518.rc1540220771@nixpkgs.nixlore.dev>
In-Reply-To: <269518.patch.1899cb0f36b7@nixpkgs.nixlore.dev>
References: <269518@nixpkgs.nixlore.dev> <269518.patch.1899cb0f36b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269518#discussion_r1540220771
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/mouse-actions.nix b/nixos/modules/programs/mouse-actions.nix
> @@ -3,13 +3,39 @@
> [...]
> +    '';
> +    package = lib.mkOption {
> +      type = lib.types.package;
> +      example = lib.literalExpression "pkgs.mouse-actions-gui";
> +      default = pkgs.mouse-actions;
> +      defaultText = lib.literalExpression "pkgs.mouse-actions";
> +      description = "Which mouse-actions package to use.";
> +    };

```suggestion
    package = lib.mkPackageOption pkgs "mouse-actions" {
      example = "pkgs.mouse-actions-gui";
    };
```
