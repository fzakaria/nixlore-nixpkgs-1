From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/nixos-rebuild-install-bootloader: fix build on hydra
Date: Fri, 23 Aug 2024 17:30:08 +0000
Message-ID: <336819.rc1729303520@nixpkgs.nixlore.dev>
In-Reply-To: <336819.rc1729296390@nixpkgs.nixlore.dev>
References: <336819@nixpkgs.nixlore.dev> <336819.rc1729296390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336819#discussion_r1729303520
X-GitHub-Login: ghpzin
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

I thought about it, but then what would be the point of keeping it.
Just so ofborg can run it on PRs ? (I am not sure it can at the current state)
And it has never run successfully since creation in october 2023 on hydra.
(preferably of course to fix it somehow, but I was not able to)
