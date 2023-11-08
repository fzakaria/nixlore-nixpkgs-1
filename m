From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-modules/generic-builder.nix: work around libc++abi issue
Date: Wed, 08 Nov 2023 14:11:46 +0000
Message-ID: <266172.c1801969250@nixpkgs.nixlore.dev>
In-Reply-To: <266172@nixpkgs.nixlore.dev>
References: <266172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266172#issuecomment-1801969250
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I haven't been following these clang changes. Could you be more specific about where would be the right place to make these fixes?

The right place is cc-wrapper. This problem affects any program that invokes `clang` to build C++ code. See also: #216047 and #150655.

My primary concern with modifying `haskell-modules/generic-builder.nix` until cc-wrapper is fixed is the number of rebuilds it will cause.

> For instance, if you don't fix `haskell-modules/generic-builder.nix`, will there be lots of downstream breakages in end-user's Haskell projects?

Depending on which modules are used, potentially.

Should I go ahead with modifying `haskell-modules/generic-builder.nix` even if it’s going to result in rebuilding effectively everything? I can target the change so it doesn’t affect Linux, but there’s no way of avoiding mass rebuilds on Darwin.
 
> > Once cc-wrapper is fixed so clang includes libc++abi automatically even when it’s invoked as just clang, these commits can be reverted.
> 
> Is there an issue/PR you could link to in the code that made it easier to track when this happens? (Maybe it is #166205?)

I pinged the [Nixpkgs/NixOS Contributions](https://matrix.to/#/#dev:nixos.org) room on Matrix to see if anyone is working on a fix. I thought someone was, but I don’t recall who offhand and don’t think there is an issue or draft PR tracking that work.
 
> Also, if these commits are meant to just all be reverted soon, it might make it easier for us if all of the changes in this PR were included in a single commit.

Depending on whether the preference is to do a localized fix here or fix it Haskell-wide at the cost of rebuilds, I can squash or push that alternative instead.
