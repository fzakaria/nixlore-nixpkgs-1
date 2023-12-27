From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium: allow for user-provided (`.overrideAttrs`) out-of-tree patches to be passed to chromium-unwrapped
Date: Wed, 27 Dec 2023 15:57:57 +0000
Message-ID: <276884.c1870431047@nixpkgs.nixlore.dev>
In-Reply-To: <276884@nixpkgs.nixlore.dev>
References: <276884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276884#issuecomment-1870431047
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm not sure if that is currently possible.

We do expose some things, like `chromium.passthru.browser` (which is the `-unwrapped` variant) and things like `chromium.passthru.mkDerivation`, but not the final _wrapped_ version.

And the final wrapped version has many instances of `rec` (in combination with `let in`) making it a nightmare to override. 

All those derivations are is desperate need of refactoring anyway.
But this probably ain't happening any time soon, given we are running low chromium maintainers and those that are left don't have much time rn.

You could probably patch nixpkgs out-of-tree locally and whatnot, but this isn't as... let's call it "ergonomic".

Can you elaborate on what kind of patches you want to add?
