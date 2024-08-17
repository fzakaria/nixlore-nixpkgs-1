From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: Fix build by fully vendoring old cryptography version nix files.
Date: Sat, 17 Aug 2024 15:54:56 +0000
Message-ID: <334286.rc1720795921@nixpkgs.nixlore.dev>
In-Reply-To: <334286.rc1716246096@nixpkgs.nixlore.dev>
References: <334286@nixpkgs.nixlore.dev> <334286.rc1716246096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334286#discussion_r1720795921
X-GitHub-Login: nh2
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

> At least `meta.knownVulnerabilities` _has_ to be set if this is in `python3Packages`.

@dotlambda Why? As per comments above, the two mentioned vulnerabilities are patched by this PR. Are there more?

> Why not just call the package from here?

@mweinelt I believe I already answered that above (https://github.com/NixOS/nixpkgs/pull/334286#issuecomment-2287668225).

That said, I found another solution, adding it to `passthru` and then using `nix-build -A ceph.python.pkgs.cryptography`.

Please take another look.
