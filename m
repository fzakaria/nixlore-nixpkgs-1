From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pagefind: update time crate, unbreak
Date: Wed, 14 Aug 2024 22:39:17 +0000
Message-ID: <334635.rc1717626104@nixpkgs.nixlore.dev>
In-Reply-To: <334635.rc1717041336@nixpkgs.nixlore.dev>
References: <334635@nixpkgs.nixlore.dev> <334635.rc1717041336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334635#discussion_r1717626104
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pagefind/default.nix b/pkgs/applications/misc/pagefind/default.nix
> @@ -32,7 +33,15 @@ rustPlatform.buildRustPackage rec {
>      hash = "sha256-pcgcu9zylSTjj5rxNff+afFBWVpN5sGtlpadG1wb93M=";
>    };
>  
> -  cargoHash = "sha256-E4gjG5GrVWkMKgjQiAvEiSy2/tx/yHKe+5isveMZ9tU=";
> +  cargoPatches = [
> +    (fetchpatch { # https://github.com/CloudCannon/pagefind/pull/680
> +      name = "cargo-update-time.patch";
> +      url = "https://github.com/CloudCannon/pagefind/commit/e6778572d225316803180db822f5cc12a936acd2.patch";

This is news to me, i've yet to experience github to stop resolving the commit even if the PR is closed and the branch deleted, and a plethora of packages in nixpkgs fetch commits from open PRs. 

There is also the recommendation from https://github.com/NixOS/nixpkgs/tree/c55e2908deb848d0e94d8170cb4b0a1e9bc30c8c/pkgs#reviewing-contributions which reads:

> patches that are remotely available are fetched rather than vendored
