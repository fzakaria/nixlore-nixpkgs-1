From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargoSetupHook, rustc: Force frame pointers for !isx86_32
Date: Mon, 30 Jun 2025 10:24:40 +0000
Message-ID: <420797.rc2174744275@nixpkgs.nixlore.dev>
In-Reply-To: <420797.rc2173884697@nixpkgs.nixlore.dev>
References: <420797@nixpkgs.nixlore.dev> <420797.rc2173884697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420797#discussion_r2174744275
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -522,7 +522,7 @@ let
>              #
>              # https://github.com/rust-lang/cargo/pull/9169
>              # https://github.com/rust-lang/cargo/issues/8285#issuecomment-634202431
> -            cargoEnvVarTarget = replaceString "-" "_" (toUpper final.rust.cargoShortTarget);
> +            cargoEnvVarTarget = replaceString "-" "_" (toUpper final.rust.rustcTarget);

So, after reading every occurrence of the word `rustcTarget` in nixpkgs, I came to the conclusion that we should put the JSON into a directory to minimize surprises.

For example, the current `doc/languages-frameworks/rust.section.md` says

> - To pass a completely custom target, define `stdenv.hostPlatform.rust.rustcTarget` with its name, and `stdenv.hostPlatform.rust.platform` with the value.  The value will be serialized to JSON in a file called `${stdenv.hostPlatform.rust.rustcTarget}.json`, and the path of that file will be used instead.

However, this is a lie. The file is actually called `{hashpart}-${stdenv.hostPlatform.rust.rustcTarget}.json`.

This not only gives us the headache that is `CARGO_TARGET_IIHHC956...`, but also the problem that when building a crate requiring a custom target, the user can no longer predictably set target-specific cargo config and crate config options for that target, or predictably refer to the `target/${rustcTarget}` directory. This doesn't seem to be intended.

Indeed, rust-hypervisor-firmware's integration tests assumes that the target json file name is just `{cpu}-unknown-none`: <https://github.com/cloud-hypervisor/rust-hypervisor-firmware/blob/main/src/integration.rs#L463>. Hypothetically, if we were to enable integration tests for r-h-f, we would need to patch these assumptions out as well. There's no reason to believe that other users of `rust.platform` are not making these kinds of (IMO completely reasonable) assumptions.
