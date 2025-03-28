From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.fetchCargoTarball: drop
Date: Fri, 28 Mar 2025 15:09:00 +0000
Message-ID: <394012.rc2018857911@nixpkgs.nixlore.dev>
In-Reply-To: <394012.rc2018748014@nixpkgs.nixlore.dev>
References: <394012@nixpkgs.nixlore.dev> <394012.rc2018748014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394012#discussion_r2018857911
X-GitHub-Login: emilazy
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

Right, the risk is actually from *not* doing this, because then you’d get reuse of cached‐but‐invalidated FODs.

I was wondering if we should print a “hey, if you just upgraded to 25.05, it’s probably because of the migration, just update the hash” message in the FOD hasher temporarily? But it might be confusing when people just actually forget to update the hash for other reasons.
