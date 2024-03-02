From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages.bolt: init at 17.0.6
Date: Sat, 02 Mar 2024 14:39:10 +0000
Message-ID: <289587.rc1509986149@nixpkgs.nixlore.dev>
In-Reply-To: <289587.patch.afac434fc522@nixpkgs.nixlore.dev>
References: <289587@nixpkgs.nixlore.dev> <289587.patch.afac434fc522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289587#discussion_r1509986149
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/bolt/default.nix b/pkgs/development/compilers/llvm/common/bolt/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  patches = additionalPatches ++ [ ./gnu-install-dirs.patch ./cmake.patch ];
> +
> +  outputs = [ "out" "lib" ];
> +
> +  meta = llvm_meta // {
> +    # the patch does not work for older version
> +    broken = !(lib.versionAtLeast version "17.0.0");

```suggestion
    broken = lib.versionOlder version "17.0.0";
```
