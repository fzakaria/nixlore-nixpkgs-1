From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixosTests: fix some eval errors and warnings
Date: Mon, 05 May 2025 05:33:29 +0000
Message-ID: <401553.rc2072861817@nixpkgs.nixlore.dev>
In-Reply-To: <401553.patch.0e2009336725@nixpkgs.nixlore.dev>
References: <401553@nixpkgs.nixlore.dev> <401553.patch.0e2009336725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401553#discussion_r2072861817
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/vm-variant.nix b/nixos/tests/vm-variant.nix
> @@ -6,12 +6,13 @@ let
> [...]
> +    system = pkgs.stdenv.hostPlatform.system;
>      modules = [
>        {
>          system.stateVersion = "25.05";
>          fileSystems."/".device = "/dev/null";
>          boot.loader.grub.device = "nodev";
> -        nixpkgs.hostPlatform = pkgs.system;
> +        nixpkgs.hostPlatform = pkgs.stdenv.hostPlatform.system;

`system` is an alias of `stdenv.hostPlatform.system` so this isn't really necessary.
