From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux: fix compiler selection
Date: Wed, 14 May 2025 10:46:36 +0000
Message-ID: <402198.rc2088645909@nixpkgs.nixlore.dev>
In-Reply-To: <402198.rc2086272290@nixpkgs.nixlore.dev>
References: <402198@nixpkgs.nixlore.dev> <402198.rc2086272290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402198#discussion_r2088645909
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -511,7 +511,7 @@ let
>          DRM_AMD_DC_DCN = lib.mkIf (with stdenv.hostPlatform; isx86 || isPower64) (
>            whenBetween "5.11" "6.4" yes
>          );
> -        DRM_AMD_DC_FP = whenAtLeast "6.4" yes;
> +        DRM_AMD_DC_FP = lib.mkIf (!stdenv.cc.isClang) (whenAtLeast "6.4" yes);

For which attribute-path specifically? I may just have missed a case.
