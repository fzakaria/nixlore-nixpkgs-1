From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/nixos-rebuild-install-bootloader: fix build on hydra
Date: Fri, 23 Aug 2024 17:24:33 +0000
Message-ID: <336819.rc1729296390@nixpkgs.nixlore.dev>
In-Reply-To: <336819.patch.c6dd442b3652@nixpkgs.nixlore.dev>
References: <336819@nixpkgs.nixlore.dev> <336819.patch.c6dd442b3652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336819#discussion_r1729296390
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-rebuild-install-bootloader.nix b/nixos/tests/nixos-rebuild-install-bootloader.nix
> @@ -1,6 +1,10 @@
>  import ./make-test-python.nix ({ pkgs, ... }: {
>    name = "nixos-rebuild-install-bootloader";
>  
> +  # test builds separate 32GB image for vm
> +  # on hydra fails with "Output limit exceeded"
> +  meta.broken = true;

Wouldn't this be better?

```suggestion
  meta.hydraPlatforms = [ ];
```

And frankly I'm not sure we should be disabling this test and breaking bootloaders.
