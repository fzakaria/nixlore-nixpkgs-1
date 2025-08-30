From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fltk14: 1.4.x-2021-12-21 -> 1.4.4, refactor
Date: Sat, 30 Aug 2025 20:06:48 +0000
Message-ID: <401257.c3239514884@nixpkgs.nixlore.dev>
In-Reply-To: <401257@nixpkgs.nixlore.dev>
References: <401257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401257#issuecomment-3239514884
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pretty sure the only thing causing re-evaluations is the `--replace-fail` change, so I think it's unlikely there's much other than noise in the review log. These are all just happening since `fltk` got poked obviously. Nothing really depends on `fltk14` yet. I planned to start moving stuff over after this PR got merged.

FWIW, I immediately started taking a look just to sanity check. `dillo-plus` is definitely not able to build for me at nixpkgs master on aarch64-darwin, so that's not new. `octave` _is_ able to build for me at nixpkgs master on aarch64-darwin. I'm currently testing it on this branch to see if it fails locally. So far it looks like it will compile just fine here so I dunno why it's failing in nixpkgs-review-gha. edit: Yep, octave doesn't seem broken by this change. I'll run a nixpkgs-review on aarch64-darwin locally.
