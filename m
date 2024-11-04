From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lix: only use LTO with GCC
Date: Mon, 04 Nov 2024 06:54:26 +0000
Message-ID: <353576.rc1827256191@nixpkgs.nixlore.dev>
In-Reply-To: <353576.rc1827189312@nixpkgs.nixlore.dev>
References: <353576@nixpkgs.nixlore.dev> <353576.rc1827189312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353576#discussion_r1827256191
X-GitHub-Login: JohnRTitor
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

This does work if that's what you are asking:
```
❯  nix build --impure --expr '(builtins.getFlake "github:nixos/nixpkgs/master").legacyPackages."${builtins.currentSystem}".libcxx.override {stdenv = (builtins.getFlake "github:nixos/nixpkgs/master").legacyPackages."${builtins.currentSystem}".clangStdenv;}' --print-out-paths 
/nix/store/nqpv4xbh5zqnvfn80702gahiklxxjcr3-libcxx-18.1.8

```

PS: if you have a shorthand for these overrides in cli, let me know!
