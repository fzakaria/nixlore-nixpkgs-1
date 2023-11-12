From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.sensei: patch flaky test
Date: Sun, 12 Nov 2023 09:05:32 +0000
Message-ID: <266911.rc1390366895@nixpkgs.nixlore.dev>
In-Reply-To: <266911.rc1390301076@nixpkgs.nixlore.dev>
References: <266911@nixpkgs.nixlore.dev> <266911.rc1390301076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266911#discussion_r1390366895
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

Maybe you could send a PR to `sensei` showing sol what you're expecting the change to be?  And then you can pull in the diff from that PR with `fetchpatch`?

Alternatively, maybe you could just set `sensei` as `dontCheck`?  You could argue that the bounds on `hspec` are incorrect in `sensei.cabal` (which we often work around here in Nixpkgs just by setting `dontCheck` when it affects tests).
