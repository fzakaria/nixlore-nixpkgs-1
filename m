From: "onnimonni" <onnimonni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age-plugin-se: init at 0.1.4
Date: Wed, 23 Apr 2025 13:33:14 +0000
Message-ID: <382902.c2824325768@nixpkgs.nixlore.dev>
In-Reply-To: <382902@nixpkgs.nixlore.dev>
References: <382902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382902#issuecomment-2824325768
X-GitHub-Login: onnimonni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it be possible to add Linux support (e.g. by [repackaging with `swiftpm2nix`](https://nixos.org/manual/nixpkgs/stable/#ssec-swift-packaging-with-swiftpm))? Currently not having Linux support means it's not possible to rekey secrets for `age1se` identities on Linux (even though the plugin isn't used for authentication, it's still needed for rekeying).
> 
> ~Also the [upstream Package.swift](https://github.com/remko/age-plugin-se/blob/aa80178bd1fbba9371141f3428460246888d1275/Package.swift#L10C1-L10C82) specifies `swift-crypto` should be _up to_ version 3.0.0, meaning last version before 3.0.0, meaning 2.6.0, but in the derivation it's 3.7.1. It still compiles fine since the package only allows macOS, and on macOS the dependency isn't used, but you might want to change it if adding Linux support. (Maybe this is what was causing the manifest issue when compiling on Linux?)~
> 
> nevermind, upon further testing the manifest issue seems to be unrelated, and also `swift-crypto` 1.x, 2.x, and 3.x are all mostly API-compatible so that shouldn't be an issue. Good news though is that packaging with `swiftpm2nix` seems to solve the manifest issue and enable compilation on Linux :)
> 
> Also-also, if it will remain macOS only, then maybe it would be possible to patch out the `swift-crypto` dependency altogether, since it isn't used?

This goes well beyond the scope of my current nix/age/swift understanding. I'm happy to let someone more experienced to continue from here to fulfil all of these wishes.

It seems that getting this merged is not that easy and I will just need to rely on installing it from homebrew instead. This is a bit sad since I would really want to use nix more not less.
