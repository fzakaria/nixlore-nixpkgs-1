From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.llvm.clang: remove -nostdlibinc flag
Date: Fri, 03 Jan 2025 18:53:58 +0000
Message-ID: <370180.rc1902073643@nixpkgs.nixlore.dev>
In-Reply-To: <370180.patch.7d27fd2b04ed@nixpkgs.nixlore.dev>
References: <370180@nixpkgs.nixlore.dev> <370180.patch.7d27fd2b04ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370180#discussion_r1902073643
X-GitHub-Login: emilazy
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

Could this be e.g. `!targetPlatform.isROCm`? Or is ROCm not actually using the proper cross‐compilation machinery?

LGTM as a temporary fix, anyway.
