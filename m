From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcodeenv: accept version & perform runtime checks
Date: Tue, 23 Jul 2024 10:25:52 +0000
Message-ID: <324248.c2244833719@nixpkgs.nixlore.dev>
In-Reply-To: <324248@nixpkgs.nixlore.dev>
References: <324248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324248#issuecomment-2244833719
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, we didn't introduce this package, it has been there for a while, no idea who else uses it.

@toonn 

>How does a derivation not working when you update Xcode, which Nix has no control over, protect "us?"

By verifying version at runtime rather than at build time. Since xcode version on the system can change AFTER the derivation has been instantiated the current way it works will ignore the xcode version change and continue working as if nothing happened, even though the version check would fail if the build was ran once again.

> I could understand the argument if this was used internally in Nixpkgs but it can't because it's impure.

No idea where else it's used.

>And you can guarantee no one will run into nasty compatibility issues between 14.3 and 15.3?

I cannot guarantee anything about behavior of xcode itself nor Apple. We have simply observed that there are cases where xcode version on the system changes and the `xcodewrapper` derivation does not detect this, since it's already built, and the xcode version is not an input, only allowed versions, so the cached build of `xcodewrapper` in Nix store is used, making the version check effective only at build time, and never again at runtime.
