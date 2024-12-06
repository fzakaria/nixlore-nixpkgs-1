From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lix: only use LTO with GCC
Date: Fri, 06 Dec 2024 23:18:53 +0000
Message-ID: <353576.rc1874113284@nixpkgs.nixlore.dev>
In-Reply-To: <353576.rc1827189312@nixpkgs.nixlore.dev>
References: <353576@nixpkgs.nixlore.dev> <353576.rc1827189312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353576#discussion_r1874113284
X-GitHub-Login: getchoo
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

This does seem to only be a missing include. Sent a patch upstream in https://gerrit.lix.systems/c/lix/+/2286

Using this override still fails when linking with things like the aws-sdk though (probably because they're using glibc?), and being a bit more forceful with libcxx usage like so
```nix
let
  pkgs = import <nixpkgs> {
    config = {
      replaceStdenv = { pkgs }: pkgs.libcxxStdenv;
    };
    overlays = [ ];
  };
in

pkgs.lix
```
results in the always fun `error: infinite recursion encountered`, so I don't think we can determine whether this is a libcxx or Darwin issue just yet

I'm inclined to say we should change this to `stdenv.cc.libcxx != null` for now, as that would cover Darwin and the possibly broken (and currently un-evaluatable) libcxx Linux build -- which can always be revisited later

Also let me know if there's anything I can help with to get this merged. Would love to see a fix after all this time :)
