From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.llvm.clang: remove -nostdlibinc flag
Date: Fri, 03 Jan 2025 19:10:19 +0000
Message-ID: <370180.rc1902085468@nixpkgs.nixlore.dev>
In-Reply-To: <370180.rc1902073643@nixpkgs.nixlore.dev>
References: <370180@nixpkgs.nixlore.dev> <370180.rc1902073643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370180#discussion_r1902085468
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -639,7 +639,7 @@ stdenvNoCC.mkDerivation {
>      # no `/usr/include`, there’s essentially no risk to dropping
>      # the flag there. See discussion in NixOS/nixpkgs#191152.
>      #
> -    + optionalString ((cc.isClang or false) && !targetPlatform.isDarwin) ''
> +    + optionalString ((cc.isClang or false) && !(cc.isROCm or false) && !targetPlatform.isDarwin) ''

From what I can tell it isn't using the cross-compilation machinery, but to be honest I know nothing about ROCm (I'm just here because Steam broke). Maybe one of the maintainers can chime in (Edit: I hadn't seen the above comments when I wrote this comment, sorry!).

Thanks for the review!
