From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Mon, 27 Nov 2023 21:57:18 +0000
Message-ID: <269551.rc1406803344@nixpkgs.nixlore.dev>
In-Reply-To: <269551.patch.bf6f0d3cf4e1@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev> <269551.patch.bf6f0d3cf4e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#discussion_r1406803344
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/ldso.nix b/nixos/modules/config/ldso.nix
> @@ -0,0 +1,61 @@
> [...]
> +  ldsoBasename = last (splitString "/" pkgs.stdenv.cc.bintools.dynamicLinker);
> +
> +  pkgs32 = pkgs.pkgsi686Linux;
> +  libDir32 = pkgs32.stdenv.hostPlatform.libDir;
> +  ldsoBasename32 = last (splitString "/" pkgs32.stdenv.cc.bintools.dynamicLinker);
> +in {
> +  options = {
> +    environment.ldso = mkOption {

This is a manner of taste and a bit of an architectural refactor but I'd find it more sensible if the different ldsos available in NixOS were all encompassed by one option.

Either through sub-options for each (`environment.ldso.stub`, `environment.ldso.nix-ld` etc.) or, since there can only ever be one ldso, an interface like this:

```
config.environment.ldso.package = pkgs: pkgs.stub-ld; # default
```

```
config.environment.ldso.package = pkgs: pkgs.nix-ld; # customisation
```

```
config.environment.ldso.enable = false; # disable
```

(You could be even more minimalist about it using only the package option (setting it null to disable) but that doesn't feel abstract enough to me.)

An interface like this would make everything a lot simpler as removes the need to have separate modules for the different ldsos, only packages (that's really what they are tbh).  
This in turn also makes it much simpler to add other ldsos in NixOS in the future as all you'd have to do is create a new package and users can simply plug it into the `package`.
