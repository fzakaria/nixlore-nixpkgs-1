From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Tue, 28 Nov 2023 09:56:49 +0000
Message-ID: <269551.rc1407503055@nixpkgs.nixlore.dev>
In-Reply-To: <269551.rc1406803344@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev> <269551.rc1406803344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#discussion_r1407503055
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

> . I could make `stub-ld` a package, but then the message would be set in very much the wrong place, imo.

I can see where you're coming from but, OTOH it's also a binary artifact built from some source code. That's a package to me, just like nix-ld.

> Also, users would need to set 2 options to disable `stub-ld` instead of one (one for the main arch and one for 32bit).

Why? As mentioned, all it'd take to disable in my design would be

```
config.environment.ldso.enable = false; # disable
```

Additionally, overriding a package is also simplified because you only need to set one option.

> I also need to consider backward compatibility for `nix-ld` users, so that pretty much brings us back to the current implementation.

Indeed looking at the nix-ld module, it does a bit more than setting the package.

I still find it simpler to have this option this way such that you don't have to do the `environment.stub-ld.install = false;` dance in every ldso module.
