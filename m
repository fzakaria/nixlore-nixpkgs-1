From: "stv0g" <stv0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ethercat: Kernel module, documentation, NixOS module and VM test
Date: Wed, 10 Apr 2024 10:52:29 +0000
Message-ID: <302959.rc1559236933@nixpkgs.nixlore.dev>
In-Reply-To: <302959.rc1559104465@nixpkgs.nixlore.dev>
References: <302959@nixpkgs.nixlore.dev> <302959.rc1559104465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302959#discussion_r1559236933
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/et/ethercat/kernel.nix b/pkgs/by-name/et/ethercat/kernel.nix
> @@ -0,0 +1,175 @@
> [...]
> +  lib,
> +  kernel,
> +  ethercat,
> +}:
> +let
> +  common = callPackage ./common.nix { };
> +
> +  deviceKernelCompatabilities = {

Exactly, the `generic` and `ccat` drivers are supported irrespective of the Kernel version.
They are activated by default here:

https://github.com/NixOS/nixpkgs/pull/302959/files#diff-b399f63d866c72ee8718c3af74adc6f25eff65ef6ffa93db3f77fd01974ee85eR40
