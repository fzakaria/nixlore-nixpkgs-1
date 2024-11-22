From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] switch-to-configuration: Rust cleanups
Date: Fri, 22 Nov 2024 09:12:37 +0000
Message-ID: <356281.rc1853568238@nixpkgs.nixlore.dev>
In-Reply-To: <356281.rc1845233564@nixpkgs.nixlore.dev>
References: <356281@nixpkgs.nixlore.dev> <356281.rc1845233564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356281#discussion_r1853568238
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
> @@ -1714,15 +1688,12 @@ won't take effect until you reboot the system.
> [...]
> -
> -        for unit in units {
> +        eprintln!(
> +            "reloading the following units: {}",
> +            format_unit_set(&units_to_reload)
> +        );
> +
> +        for unit in &units_to_reload {

Yes, I should have pointed this change in semantics out more clearly.

As opposed to HashSets, [BTreeSets](https://doc.rust-lang.org/std/collections/struct.BTreeSet.html) are deterministic for the purposes of iterating over them, because they produce elements in order:

> Iterators returned by BTreeSet::iter and BTreeSet::into_iter produce their items in order, and take worst-case logarithmic and amortized constant time per item returned.

This does not restore the previous behavior, but it will result in deterministic behavior (i.e. the units will be reloaded in the same order every time).

If we are not married to the lowercase ordering when printing units that need to be restarted/etc, we can also remove the manual sorting step and further simplify the code. But maybe this is for another day. I don't want to shave the yak here. :smile:
