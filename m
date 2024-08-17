From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: Fix build by fully vendoring old cryptography version nix files.
Date: Sat, 17 Aug 2024 16:22:17 +0000
Message-ID: <334286.rc1720799558@nixpkgs.nixlore.dev>
In-Reply-To: <334286.rc1716246096@nixpkgs.nixlore.dev>
References: <334286@nixpkgs.nixlore.dev> <334286.rc1716246096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334286#discussion_r1720799558
X-GitHub-Login: emilazy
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

We often set `knownVulnerabilities` for EOL security libraries that won’t get further fixes even in the absence of specific flaws, but if it’s only accessible through the `ceph` package that might not be important. The current version seems better to me and we could always hide away the package further later if necessary, so I think I’d be happy to merge with this approach. The left‐over `cryptography_40` definition would presumably break eval, however.
