From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.kaleido Re-enable on Darwin
Date: Fri, 06 Sep 2024 17:39:51 +0000
Message-ID: <339876.c2334530086@nixpkgs.nixlore.dev>
In-Reply-To: <339876@nixpkgs.nixlore.dev>
References: <339876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339876#issuecomment-2334530086
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was actually wrong – you used `lib.optional` without the `lib.optionals`, so it was either an empty list or a list of one element, containing a list with those three elements. (`lib.optional stdenv.isDarwin Cocoa` is the same as `lib.optionals stdenv.isDarwin [ Cocoa ]`; I try to always use the latter because of how easy it is to mess up with `lib.optional stdenv.isDarwin [ Cocoa ]`.)

But the basic issue there was just one of parsing: `[ a b c ]` is different from `[ (a b c) ]`. `lib.optionals stdenv.isLinux [ (callPackage …) ]` would have done what you intended, although still perhaps not what you want (since using a list there is still a little odd, although it would I think have basically worked).

Will merge after ofborg is happy on Linux (ping me if I lose track).
