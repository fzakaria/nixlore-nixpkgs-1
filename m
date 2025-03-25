From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] llvmPackages_{12,13,14,15,16,17,18,19,20,git}.llvm: refactor
Date: Tue, 25 Mar 2025 13:00:42 +0000
Message-ID: <389873.rc2012042141@nixpkgs.nixlore.dev>
In-Reply-To: <389873.patch.8b2100478002@nixpkgs.nixlore.dev>
References: <389873@nixpkgs.nixlore.dev> <389873.patch.8b2100478002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389873#discussion_r2012042141
X-GitHub-Login: avnik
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

Here and in some places above worth to use
```suggest
-url = "https://github.com/llvm/llvm-project/commit/1e8df9e85a1ff213e5868bd822877695f27504ad.patch";
+url = "https://github.com/llvm/llvm-project/commit/1e8df9e85a1ff213e5868bd822877695f27504ad.patch?full_index=1";
```

and update hashes appropriately. See #257446
