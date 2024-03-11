From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildHarePackage: init
Date: Mon, 11 Mar 2024 02:02:33 +0000
Message-ID: <294881.c1987499249@nixpkgs.nixlore.dev>
In-Reply-To: <294881@nixpkgs.nixlore.dev>
References: <294881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294881#issuecomment-1987499249
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if the same goal here can be achieved via a setup hook, i would prefer that. `mkDerivation` + setup hooks is great as a package author because it represents a single workflow that works (and works _consistently_) for every occasion: the `build{Lang}Package` world is one in which i need to learn a new tool for every language despite that those distinct tools all aim to achieve the same thing as eachother in the end. it's kind of the opposite of abstraction.

it's also pretty tough to get a `build*Package` helper to work under all the same edge cases that `stdenv.mkDerivation` covers. package splicing and overriding are the usual problem makers, and then `build*Package (finalAttrs: { ... })` is an idiom lots of these outright don't support.

anyway, i'm sure there's been more detailed discussion around what i just wrote before in nixpkgs, but i don't know where that would be :( the closest i could find is [this discussion](https://github.com/NixOS/nixpkgs/pull/241741#issuecomment-1627467997) when zig was considering a `buildZigPackage` helper. might be worth pinging some of the more experienced maintainers from that thread on this if we're split.
