From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: Fix build by fully vendoring old cryptography version nix files.
Date: Wed, 14 Aug 2024 02:54:27 +0000
Message-ID: <334286.rc1716246096@nixpkgs.nixlore.dev>
In-Reply-To: <334286.patch.36459caf6823@nixpkgs.nixlore.dev>
References: <334286@nixpkgs.nixlore.dev> <334286.patch.36459caf6823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334286#discussion_r1716246096
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
> @@ -201,35 +203,7 @@ let
> [...]
> -          ./python-cryptography-Cherry-pick-fix-for-CVE-2023-49083-on-cryptography-40.patch
> -        ];
> -
> -        # Tests would require overriding `cryptography-vectors`, which is not currently
> -        # possible/desired, see: https://github.com/NixOS/nixpkgs/pull/281858#pullrequestreview-1841421866
> -        doCheck = false;
> -      });
> +      cryptography = self.cryptography_40;

Why not just call the package from here?

```
cryptography = self.callPackage ./cryptography.nix {};
```

And with my Python maintainer hat on: I really don't want an old cryptography package in the python package set. People will ignore the warnings and reuse it not matter what. Comments do not help and there are too many PRs touching python packages to gatekeep this properly.
