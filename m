From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc*Binary: work around com.apple.provenance xattr
Date: Wed, 04 Jun 2025 22:53:33 +0000
Message-ID: <413450.c2941845343@nixpkgs.nixlore.dev>
In-Reply-To: <413450@nixpkgs.nixlore.dev>
References: <413450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413450#issuecomment-2941845343
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can update it for `ghc902Binary`. Should I retarget to `haskell-updates`?

> Is this an issue in the source built GHCs as well? I remember we have to give it XATTR there for some reason, so this would be worrying.

It’s only an issue for the bindists because `libiconv.dylib` is symlinked into `$out` prior to running `xattr`. The source builds link against `libiconv.dylib` instead, so they aren’t affected.
