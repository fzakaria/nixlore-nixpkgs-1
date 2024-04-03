From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildCrystalPackage: add copyShardDeps flag
Date: Wed, 03 Apr 2024 17:11:08 +0000
Message-ID: <289266.rc1550141190@nixpkgs.nixlore.dev>
In-Reply-To: <289266.patch.f2b185f85801@nixpkgs.nixlore.dev>
References: <289266@nixpkgs.nixlore.dev> <289266.patch.f2b185f85801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289266#discussion_r1550141190
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/crystal/build-package.nix b/pkgs/development/compilers/crystal/build-package.nix
> @@ -79,7 +82,8 @@ stdenv.mkDerivation (mkDerivationArgs // {
>        ++ lib.optional (lockFile != null) "cp ${lockFile} ./shard.lock"
>        ++ lib.optionals (shardsFile != null) [
>          "test -e lib || mkdir lib"
> -        "for d in ${crystalLib}/*; do ln -s $d lib/; done"
> +        (if !copyShardDeps then "for d in ${crystalLib}/*; do ln -s $d lib/; done"
> +          else "for d in ${crystalLib}/*; do cp -r $d/ lib/; done; chmod -R +w lib/")

```suggestion
        (if copyShardDeps then "for d in ${crystalLib}/*; do cp -r $d/ lib/; done; chmod -R +w lib/"
          else "for d in ${crystalLib}/*; do ln -s $d lib/; done")
```
we can make this a bit more straight forward
