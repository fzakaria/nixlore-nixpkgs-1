From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.fetchCargoTarball: drop
Date: Sun, 30 Mar 2025 17:55:14 +0000
Message-ID: <394012.rc2020217796@nixpkgs.nixlore.dev>
In-Reply-To: <394012.rc2020205024@nixpkgs.nixlore.dev>
References: <394012@nixpkgs.nixlore.dev> <394012.rc2020205024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394012#discussion_r2020217796
X-GitHub-Login: TomaSajt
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

There is a helper called `invalidateFetcherByDrvHash` that makes the `name` value of the FOD always dependent on the derivation's hash, thus always "invalidating" it (making it always get re-fetched).
However I couldn't find much in favor of my definition being the correct usage.

I see that in https://github.com/NixOS/nixpkgs/pull/376038  "invalidate" also meant "break".

So... I don't know. Let's keep it as "invalidate".

Though, if the "invalidate" naming is already taken what would you call the "needs-to-be-refetched-to-make-sure-its-actually-correct" state of a FOD?
