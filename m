From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.sensei: patch flaky test
Date: Sat, 11 Nov 2023 23:35:33 +0000
Message-ID: <266911.rc1390301076@nixpkgs.nixlore.dev>
In-Reply-To: <266911.patch.be36bce31c5b@nixpkgs.nixlore.dev>
References: <266911@nixpkgs.nixlore.dev> <266911.patch.be36bce31c5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266911#discussion_r1390301076
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1046,13 +1046,16 @@ self: super: {
> [...]
>  
> -  # requires git at test-time *and* runtime, but we'll just rely on users to
> -  # bring their own git at runtime. Additionally, sensei passes `-package
> -  # hspec-meta` to GHC in the tests, but doesn't depend on it itself.
> -  sensei = overrideCabal (drv: {
> +  # patch out a flaky test that depends on output from hspec >= v2.11.7.
> +  # https://github.com/hspec/sensei/issues/125
> +  sensei = appendPatch ./patches/sensei.patch (overrideCabal (drv: {

We generally try to pull patches from upstream if at all possible.  There should be a few examples of `fetchpatch` in this file showing creative ways of pulling from individual commits or PRs (even targeting individual files within a commit).

Would it be possible to change this to a use of `fetchpatch`?
