From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Mon, 12 Aug 2024 08:29:33 +0000
Message-ID: <324127.rc1713355083@nixpkgs.nixlore.dev>
In-Reply-To: <324127.rc1713091446@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev> <324127.rc1713091446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#discussion_r1713355083
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich/machine-learning.nix b/pkgs/by-name/im/immich/machine-learning.nix
> @@ -0,0 +1,85 @@
> +{
> +  lib,
> +  src,
> +  immich,
> +  python3,
> +}:
> +python3.pkgs.buildPythonApplication {

> what is "splicing"

The [cross-compilation](https://nixos.org/manual/nixpkgs/unstable/#ssec-cross-dependency-implementation) [machinery](https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.customisation.makeScopeWithSplicing) that makes `mkDerivation` take `buildInputs` and `nativeBuildInputs` from different platforms.

> why do we want it here

It's part of nixpkgs functionality, best not to have it broken without reason
