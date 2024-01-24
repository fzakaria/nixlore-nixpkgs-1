From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stratisd: fix build due to unused imports
Date: Wed, 24 Jan 2024 07:56:28 +0000
Message-ID: <283324.rc1464472474@nixpkgs.nixlore.dev>
In-Reply-To: <283324.rc1464135762@nixpkgs.nixlore.dev>
References: <283324@nixpkgs.nixlore.dev> <283324.rc1464135762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283324#discussion_r1464472474
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/stratisd/default.nix b/pkgs/tools/filesystems/stratisd/default.nix
> @@ -43,6 +44,22 @@ stdenv.mkDerivation rec {
> [...]
> +      name = "./remove-unused-imports.patch";
> +      url = "https://github.com/stratis-storage/stratisd/commit/78440de6e6ed8eab5ddd25dbdfb7804d0698f2a2.patch";
> +      hash = "sha256-RW2nyAWaoIbqrgbhCApQsMXkJWtWoOWL3VO7fIImJgY=";
> +    })
> +
> +    # Can be removed with the next release after v. 3.6.3
> +    (fetchpatch {
> +      name = "./flag-import-not-used-in-build-as-test-only.patch";

D'oh! Those were a remnant of me testing things with an offline patch first. Thanks!
