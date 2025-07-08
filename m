From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Minimal: remove dependency on pkg-config + add withMinimal flag
Date: Tue, 08 Jul 2025 12:23:16 +0000
Message-ID: <417581.c3048721546@nixpkgs.nixlore.dev>
In-Reply-To: <417581@nixpkgs.nixlore.dev>
References: <417581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417581#issuecomment-3048721546
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you sure? I think removing these flags would have the downside that overriding individual flags would not propagate as expected anymore.
> 
> For example, if I remove `withLibxcrypt` from the signature, the following statement further down in the expression
> 
> ```
>  LIBS = "${optionalString (!stdenv.hostPlatform.isDarwin && withLibxcrypt) "-lcrypt"}";
> ```
> 
> ... would have to change to
> 
> ```
>  LIBS = "${optionalString (!stdenv.hostPlatform.isDarwin && libxcrypt != null && !withMinimal) "-lcrypt"}";
> ```
> 
> The consequence is that it would be harder to re-introduce libxcrypt via override. Eg. `python3Minimal.override {libxcrypt = pkgs.libxcryp}` would break the build now, because `-lcrypt` is still not set.

I’m not a Python maintainer, so take what I have to say with a grain of salt; it’s really up to @mweinelt :)

For me it’s about public API and what’s supported. Overriding dependencies manually to `null` or other things is clearly poking at internals somewhat and obviously might break; it’s something you do at your own risk. Offering an explicit feature flag is an invitation to use it and implies a maintenance and support burden that quickly becomes hard to satisfy because of the combinatorial explosion of flag combinations that can interact with each other to break things. So I personally prefer only adding feature flags when there is a strong justification for varying something independently and it feels like something that can and should be reliably supported going forward. (Relatedly, I dislike the fact that the `callPackage`/`override` interface conflates “implementation details” like how the package gets dependencies – even purely build‐time ones – and “exposed API” like feature flags. Even switching around the package set arguments you use to obtain the exact same package is technically a breaking change. I would prefer we had a cleaner separation between a user‐facing override API for intentionally exposed configuration, and something that handles monkey‐patching tasks like swapping out dependencies and `overrideAttrs`.)

It may be that there’s sufficient demand for “almost‐minimal Pythons” that having separate toggles makes sense. OTOH, in the Darwin bootstrap, we need more than `python3Minimal` for Meson and we just build a vanilla Python with all the features, and that works okay. So my personal inclination is to just support a binary toggle of minimal vs. vanilla, with the hope that if someone needs something in‐between they can send a PR and we can discuss the best options, and I wouldn’t have added the existing separate flags that go into the current state of `python3Minimal`. All that said, I have no standing here and fully defer to whatever you and @mweinelt think is best.

Thanks again for working on this. I’m eager to see less Bash. I wanted to use Python in https://github.com/NixOS/nixpkgs/pull/418819 to make it less slow but it wasn’t really an option since I needed to use it in the GCC package.
