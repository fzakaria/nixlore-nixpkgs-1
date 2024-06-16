From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{12,13,14,15,16,17,18,git}: Allow overriding dependencies
Date: Sun, 16 Jun 2024 16:41:08 +0000
Message-ID: <320261.rc1641917014@nixpkgs.nixlore.dev>
In-Reply-To: <320261.patch.40a7f218c554@nixpkgs.nixlore.dev>
References: <320261@nixpkgs.nixlore.dev> <320261.patch.40a7f218c554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320261#discussion_r1641917014
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/12/default.nix b/pkgs/development/compilers/llvm/12/default.nix
> @@ -17,6 +19,7 @@
>      then null
>      else pkgs.bintools
>  , darwin
> +, ... # Allows passthrough to packages via newScope.

> OK. Are you happy if I add , ... to this patch? That way it would be possible to override other things in the future should they be added, and the top level documents the arguments to all llvmPackages as they are today, at least.

(i didn't read the last part of this comment correctly when responding to it).

thanks for adding the `...`.

> the top level documents the arguments to all llvmPackages as they are today, at least.

so i am not sure about having the union of all llvmPackages subpackage arguments in the lop level given they can go stale and it is somewhat non-obvious what all the extra arguments are for given they aren't used in `llvm/[:digit:]/default.nix`. my preference would be to only have the args used in `llvm/[:digit:]/default.nix` and let the `...` take care of the rest.
