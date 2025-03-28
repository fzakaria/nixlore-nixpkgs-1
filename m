From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] llvmPackages_{12,13,14,15,16,17,18,19,20,git}.llvm: refactor
Date: Fri, 28 Mar 2025 19:09:54 +0000
Message-ID: <389873.rc2019198112@nixpkgs.nixlore.dev>
In-Reply-To: <389873.rc2012042141@nixpkgs.nixlore.dev>
References: <389873@nixpkgs.nixlore.dev> <389873.rc2012042141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389873#discussion_r2019198112
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
> @@ -48,670 +45,805 @@ let
> [...]
> +        })
> +      ]
> +      ++
> +        lib.optionals (lib.versionAtLeast release_version "17" && lib.versionOlder release_version "19")
> +          [
> +            # Fixes test-suite on glibc 2.40 (https://github.com/llvm/llvm-project/pull/100804)
> +            (fetchpatch {
> +              url = "https://github.com/llvm/llvm-project/commit/1e8df9e85a1ff213e5868bd822877695f27504ad.patch";

If your colleague has a hash mismatch, but you don't, then you could both diff your respective versions of the patch and figure out what's changing.  I can reproduce the patch with the hash present here.
