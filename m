From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosMinimal: init - nixos with minimal modules
Date: Fri, 09 May 2025 13:34:10 +0000
Message-ID: <401751.rc2081706681@nixpkgs.nixlore.dev>
In-Reply-To: <401751.patch.a1738af3b2b8@nixpkgs.nixlore.dev>
References: <401751@nixpkgs.nixlore.dev> <401751.patch.a1738af3b2b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401751#discussion_r2081706681
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-minimal.nix b/nixos/tests/nixos-minimal.nix
> @@ -0,0 +1,11 @@
> +{
> +  pkgs ? import ../.. { },
> +}:
> +let
> +  nixos = pkgs.nixosMinimal {

```suggestion
  # aka `lib.nixos` in the nixpkgs flake
  nixos = import ../lib/default.nix { };
  conf = nixos.lib.evalModules { modules = [ {
```
