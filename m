From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.fetchCargoTarball: drop
Date: Fri, 28 Mar 2025 16:18:58 +0000
Message-ID: <394012.rc2018968600@nixpkgs.nixlore.dev>
In-Reply-To: <394012.rc2018748014@nixpkgs.nixlore.dev>
References: <394012@nixpkgs.nixlore.dev> <394012.rc2018748014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394012#discussion_r2018968600
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
> @@ -50,7 +49,7 @@ lib.extendMkDerivation {
>        cargoDepsHook ? "",
>        buildType ? "release",
>        meta ? { },
> -      useFetchCargoVendor ? false,
> +      useFetchCargoVendor ? true,

24.11 will still need the flag to be set.
When backporting we need to make sure that useFetchCargoVendor = true is still present, otherwise we will get a hash mismatch.

But in case someone forgets about it, it will not go undetected because the derivation name is guaranteed to be different with fetchCargoTarball and fetchCargoVendor, thus it will not blindly fetch from the cache.
