From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polkadot: fix compilation with rust 1.80
Date: Tue, 13 Aug 2024 17:45:44 +0000
Message-ID: <334414.rc1715693721@nixpkgs.nixlore.dev>
In-Reply-To: <334414.patch.eb51ddc8827e@nixpkgs.nixlore.dev>
References: <334414@nixpkgs.nixlore.dev> <334414.patch.eb51ddc8827e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334414#discussion_r1715693721
X-GitHub-Login: Pandapip1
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

This should link to the commit's patch, since this PR is merged.

```suggestion
      url = "https://github.com/paritytech/polkadot-sdk/commit/326342fe63297668d74fc69095090e53d43a2b0a.patch";
```
