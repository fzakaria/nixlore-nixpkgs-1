From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.fetchCargoTarball: drop
Date: Fri, 28 Mar 2025 16:21:30 +0000
Message-ID: <394012.rc2018972050@nixpkgs.nixlore.dev>
In-Reply-To: <394012.rc2018748014@nixpkgs.nixlore.dev>
References: <394012@nixpkgs.nixlore.dev> <394012.rc2018748014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394012#discussion_r2018972050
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

> AFAIUI eval warnings still get triggered whether or not a FOD hash is invalidated or not. So every eval of the package would show this warning.

I’m talking about people upgrading from 24.11 to 25.05 with third‐party packages that have `useFetchCargoVendor` unset. Not about Nixpkgs use. After this PR they won’t get an eval warning but they will get a FOD error. I think that’s probably okay, but we could add a temporary message to the end of the FOD fetcher output if we could think of useful advice to give that won’t be confusing in other situations.
