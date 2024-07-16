From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lvm2: 2.03.23 -> 2.03.25
Date: Tue, 16 Jul 2024 15:54:08 +0000
Message-ID: <312314.rc1679676213@nixpkgs.nixlore.dev>
In-Reply-To: <312314.patch.bd0539cb2086@nixpkgs.nixlore.dev>
References: <312314@nixpkgs.nixlore.dev> <312314.patch.bd0539cb2086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312314#discussion_r1679676213
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/lvm.nix b/nixos/modules/tasks/lvm.nix
> @@ -89,7 +89,7 @@ in {
>      (mkIf cfg.boot.vdo.enable {
>        boot = {
>          initrd = {
> -          kernelModules = [ "kvdo" ];
> +          kernelModules = [ "dm-vdo" ];

Shouldn't we have an assertion that if this is enabled the kernel is a recent enough version?
