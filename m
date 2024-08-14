From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polkadot: fix compilation with rust 1.80
Date: Wed, 14 Aug 2024 12:16:07 +0000
Message-ID: <334414.rc1716819931@nixpkgs.nixlore.dev>
In-Reply-To: <334414.rc1715693721@nixpkgs.nixlore.dev>
References: <334414@nixpkgs.nixlore.dev> <334414.rc1715693721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334414#discussion_r1716819931
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/polkadot/default.nix b/pkgs/applications/blockchains/polkadot/default.nix
> @@ -51,6 +52,15 @@ rustPlatform.buildRustPackage rec {
>      };
>    };
>  
> +  cargoPatches = [
> +    # NOTE: bump `time` dependency to be able to build with rust 1.80
> +    # should be removed on the next release
> +    (fetchpatch {
> +      url = "https://github.com/paritytech/polkadot-sdk/pull/5149.patch";

If the PR is merged, this makes no difference. We only must fetch a commit if the PR is not merged.
