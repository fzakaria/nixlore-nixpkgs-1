From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lix: only use LTO with GCC
Date: Mon, 04 Nov 2024 07:06:43 +0000
Message-ID: <353576.rc1827266055@nixpkgs.nixlore.dev>
In-Reply-To: <353576.rc1827189312@nixpkgs.nixlore.dev>
References: <353576@nixpkgs.nixlore.dev> <353576.rc1827189312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353576#discussion_r1827266055
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/common.nix b/pkgs/tools/package-management/lix/common.nix
> @@ -190,7 +190,7 @@ stdenv.mkDerivation {
>      [
>        # Enable LTO, since it improves eval performance a fair amount
>        # LTO is disabled on static due to strange linking errors
> -      (lib.mesonBool "b_lto" (!stdenv.hostPlatform.isStatic))
> +      (lib.mesonBool "b_lto" (!stdenv.hostPlatform.isStatic && stdenv.cc.isGNU))

```
nix-build -E 'with import ./.{}; lix.override { stdenv = llvmPackages.libcxxStdenv; }'
```
uses `libc++`.  -- did not try to build tho
