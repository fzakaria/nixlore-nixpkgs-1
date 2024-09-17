From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Tue, 17 Sep 2024 21:24:39 +0000
Message-ID: <324911.rc1764034047@nixpkgs.nixlore.dev>
In-Reply-To: <324911.rc1764029346@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev> <324911.rc1764029346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#discussion_r1764034047
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/xen-dom0.nix b/nixos/modules/virtualisation/xen-dom0.nix
> @@ -1,213 +1,733 @@
> [...]
> +      description = "Whether to enable Xen debug tracing and logging for Domain 0.";
>      };
>  
> -    virtualisation.xen.package-qemu = mkOption {
> -      type = types.package;
> -      defaultText = literalExpression "pkgs.xen";
> -      example = literalExpression "pkgs.qemu_xen-light";
> +    package = lib.options.mkOption {

I believe this will work?
```nix
       mkPackageOption pkgs "xen" {
         relatedPackages = [];
       }
```
