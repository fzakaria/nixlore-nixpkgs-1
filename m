From: "obfusk" <obfusk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jiten
Date: Thu, 14 Dec 2023 22:03:11 +0000
Message-ID: <271600.c1856747899@nixpkgs.nixlore.dev>
In-Reply-To: <271600@nixpkgs.nixlore.dev>
References: <271600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271600#issuecomment-1856747899
X-GitHub-Login: obfusk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry! I haven't been able to work on Jiten for a while, so I missed this. The problem seems to be an incompatible change in test cookies in `werkzeug` 2.3.0; tracking this upstream in obfusk/jiten#159.

I'm not yet sure when I'll be able to release a new version of Jiten (and I'm not currently working on nixpkgs as I do not currently have a working nix install), but this should be fixed on master now; this patch seems to fix compatibility with newer flask & werkzeug: https://github.com/obfusk/jiten/compare/476fa5d...2c553c5

> it was pointed out to me elsewhere that since jiten is non-free, Hydra doesn't run the tests for it; that's probably how this happened

Only the pitch data files and mp3s are non-free (non-commercial use only). Maybe we can eventually add a second `jiten-foss` package or something -- simply not checking out the non-free submodule before building should work, but the current tests will likely fail, so I'd have to account for that first -- for users that don't want the non-free data files? That one could then be tested automatically, which should catch most errors in regular `jiten` too (though I'd have caught this in CI if not for the fact I wasn't able to work on Jiten for a year).
