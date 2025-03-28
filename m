From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.fetchCargoTarball: drop
Date: Fri, 28 Mar 2025 14:06:40 +0000
Message-ID: <394012.rc2018751071@nixpkgs.nixlore.dev>
In-Reply-To: <394012.rc2018748014@nixpkgs.nixlore.dev>
References: <394012@nixpkgs.nixlore.dev> <394012.rc2018748014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394012#discussion_r2018751071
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

No invalid hashes will go undetected, because a different name will cause FOD hashes to be invalidated. (We have changed the name of the FODs)
