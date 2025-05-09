From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixosTests: fix some eval errors and warnings
Date: Fri, 09 May 2025 17:39:41 +0000
Message-ID: <401553.rc2082181398@nixpkgs.nixlore.dev>
In-Reply-To: <401553.rc2072861817@nixpkgs.nixlore.dev>
References: <401553@nixpkgs.nixlore.dev> <401553.rc2072861817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401553#discussion_r2082181398
X-GitHub-Login: roberth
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

@wolfgangwalther would the following be an improvement, in general? It preserves more platform configuration, but iirc you mentioned some issue with passing an already elaborated system.

```suggestion
        nixpkgs.hostPlatform = pkgs.stdenv.hostPlatform;
```
