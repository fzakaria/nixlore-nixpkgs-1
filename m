From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pagefind: update time crate, unbreak
Date: Thu, 15 Aug 2024 05:44:17 +0000
Message-ID: <334635.rc1717978668@nixpkgs.nixlore.dev>
In-Reply-To: <334635.rc1717041336@nixpkgs.nixlore.dev>
References: <334635@nixpkgs.nixlore.dev> <334635.rc1717041336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334635#discussion_r1717978668
X-GitHub-Login: alyssais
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

GitHub will preserve it if the PR is closed and branch deleted.  What they won't do is preserve it if the PR is force pushed.  You can see this by going to any old Nixpkgs PR that was force pushed (arbitrary example: PR 123456), and trying to view the commits that preceded the final force push.
