From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/sudo: bring in line with release notes
Date: Wed, 25 Oct 2023 21:01:38 +0000
Message-ID: <262790.rc1372322731@nixpkgs.nixlore.dev>
In-Reply-To: <262790.patch.b9423822168b@nixpkgs.nixlore.dev>
References: <262790@nixpkgs.nixlore.dev> <262790.patch.b9423822168b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262790#discussion_r1372322731
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/sudo.nix b/nixos/modules/security/sudo.nix
> @@ -30,61 +32,67 @@ in
> [...]
> +      '';
>      };
>  
> -    security.sudo.package = mkOption {
> +    package = mkOption {
>        type = types.package;
>        default = pkgs.sudo;
>        defaultText = literalExpression "pkgs.sudo";

Cannot suggest accross this diff either

```suggestion
    package = lib.mkPackageOptionMD pkgs "sudo" { };
```
