From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/incus: init module and tests
Date: Fri, 20 Oct 2023 18:12:37 +0000
Message-ID: <262347.rc1367355365@nixpkgs.nixlore.dev>
In-Reply-To: <262347.patch.3132ba6cdaf6@nixpkgs.nixlore.dev>
References: <262347@nixpkgs.nixlore.dev> <262347.patch.3132ba6cdaf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262347#discussion_r1367355365
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/incus.nix b/nixos/modules/virtualisation/incus.nix
> @@ -0,0 +1,251 @@
> [...]
> +      lxcPackage = lib.mkOption {
> +        type = lib.types.package;
> +        default = pkgs.lxc;
> +        defaultText = lib.literalExpression "pkgs.lxc";
> +        description = lib.mdDoc ''
> +          The LXC package to use with Incus (required for AppArmor profiles).
> +        '';
> +      };

```suggestion
      lxcPackage = lib.mkPackageOptionMD pkgs "lxc" { };
```
