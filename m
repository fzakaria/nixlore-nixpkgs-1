From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.fetchCargoTarball: drop
Date: Sun, 30 Mar 2025 17:36:39 +0000
Message-ID: <394012.rc2020214337@nixpkgs.nixlore.dev>
In-Reply-To: <394012.rc2020205024@nixpkgs.nixlore.dev>
References: <394012@nixpkgs.nixlore.dev> <394012.rc2020205024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394012#discussion_r2020214337
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2505.section.md b/doc/release-notes/rl-2505.section.md
> @@ -25,9 +25,12 @@
>    The `nixLog` function, which logs unconditionally, was also re-introduced and modified to prefix messages with the function name of the caller.
>    For more information, [see this PR](https://github.com/NixOS/nixpkgs/pull/370742).
>  
> -- The `rustPlatform.fetchCargoTarball` function is deprecated, because it relied on `cargo vendor` not changing its output format to keep fixed-output derivation hashes the same, which is a Nix invariant, and Cargo 1.84.0 changed `cargo vendor`'s output format.
> -  It should generally be replaced with `rustPlatform.fetchCargoVendor`, but `rustPlatform.importCargoLock` may also be appropriate in some circumstances.
> -  `rustPlatform.buildRustPackage` users must set `useFetchCargoVendor` to `true` and regenerate the `cargoHash`.
> +- Rust packages will need to regenerate their `cargoHash`.
> +  Cargo 1.84.0 changed the format of `cargo vendor` output, which invalidated all existing `rustPlatform.fetchCargoTarball` hashes.

In a literal sense, the hashes were previously valid and are no longer. I agree that there could potentially be confusion with the specific sense of cache invalidation (which is an operation you perform when the underlying result changes, making the cache entry no longer valid), but I’m hoping the context here makes it clear?

I don’t object to “broke” here if you have a strong opinion, though.
