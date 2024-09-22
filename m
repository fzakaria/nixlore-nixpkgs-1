From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: Reinstate overriding across whole package set
Date: Sun, 22 Sep 2024 17:28:20 +0000
Message-ID: <341855.rc1770599162@nixpkgs.nixlore.dev>
In-Reply-To: <341855.rc1762269265@nixpkgs.nixlore.dev>
References: <341855@nixpkgs.nixlore.dev> <341855.rc1762269265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341855#discussion_r1770599162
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

Thanks for testing - can you confirm that the commit on which this is based will build llvmPackages_13? (If not just say and I'll do it when I get a chance)
