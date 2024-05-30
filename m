From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixosTests.nix-misc: split from nixosTests.misc
Date: Thu, 30 May 2024 16:14:22 +0000
Message-ID: <315927.rc1621036195@nixpkgs.nixlore.dev>
In-Reply-To: <315927.patch.e124b02edd3f@nixpkgs.nixlore.dev>
References: <315927@nixpkgs.nixlore.dev> <315927.patch.e124b02edd3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315927#discussion_r1621036195
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/common.nix b/pkgs/tools/package-management/lix/common.nix
> @@ -260,7 +260,7 @@ let
>      passthru = {
>        inherit aws-sdk-cpp boehmgc;
>        tests = {
> -        misc = nixosTests.misc.lix.passthru.override { nixPackage = self; };
> +        misc = nixosTests.nix-misc.lix.passthru.override { nixPackage = self; };

@RaitoBezarius This doesn't work before or after this PR or at 3388179c48fa673ae466f12d15cd7864b8e7cd3c when the line was added

```
$ nix build ".#lix.tests.misc"
error: attribute 'passthru' missing
```

The similarly patterned spark works

```
nix-repl> nixosTests.nix-misc.default
«derivation /nix/store/4qvam2nhs4dy5cibswrj1pici8s32h2p-vm-test-run-misc.drv»

nix-repl> nixosTests.spark.default
{ passthru = { ... }; recurseForDerivations = true; sparkCluster = «derivation /nix/store/ym7yki4znrln73ng96rj4fl7rsz95v99-vm-test-run-spark.drv»; }
```

https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/spark/default.nix

Weird...
