From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: Reinstate overriding across whole package set
Date: Sun, 22 Sep 2024 16:14:23 +0000
Message-ID: <341855.rc1770586976@nixpkgs.nixlore.dev>
In-Reply-To: <341855.rc1762269265@nixpkgs.nixlore.dev>
References: <341855@nixpkgs.nixlore.dev> <341855.rc1762269265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341855#discussion_r1770586976
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
> @@ -53,25 +58,29 @@ let
> [...]
> +            inherit
> +              officialRelease
> +              gitRelease
> +              monorepoSrc
> +              version
> +              ;
> +          }
> +          // packageSetArgs # Allow overrides.

Marked unresolved for you. I think we need someone to break the tie. My point is that the recipe has conditional logic which pulls in the correct stdenv required to build a given LLVM version. If I splat the args in after the conditional logic, the original stdenv would override the conditional logic. This is clearly not what we want. So, I reason that if we put the conditional logic after the args, it's still possible for someone to apply overrides; they just need to override gcc12Stdenv on the input if the conditional logic is in effect.
