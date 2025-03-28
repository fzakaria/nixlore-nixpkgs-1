From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.fetchCargoTarball: drop
Date: Fri, 28 Mar 2025 16:03:02 +0000
Message-ID: <394012.rc2018943167@nixpkgs.nixlore.dev>
In-Reply-To: <394012.rc2018748014@nixpkgs.nixlore.dev>
References: <394012@nixpkgs.nixlore.dev> <394012.rc2018748014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394012#discussion_r2018943167
X-GitHub-Login: alyssais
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

> AFAIUI eval warnings still get triggered whether or not a FOD hash is invalidated or not. So every eval of the package would show this warning.

Only if `useFetchCargoVendor` was explicitly set to false. I'm much more worried about the common case of it not being set at all.
