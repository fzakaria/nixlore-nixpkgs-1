From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hledger-utils
Date: Wed, 15 Nov 2023 19:57:05 +0000
Message-ID: <267682.c1813174670@nixpkgs.nixlore.dev>
In-Reply-To: <267682@nixpkgs.nixlore.dev>
References: <267682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267682#issuecomment-1813174670
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A first bisection (`--first-parent`) has identified c2f3ec724ca79b02b9aaf3b33ea8a47c47a424c4, which would even make kind of sense, if we accept that an update of GHC and the runtime might have changed the behaviour of `hledger` itself in a sense.

Still, I will now do a finer bisection between c2f3ec724ca79b02b9aaf3b33ea8a47c47a424c4 (bad) and 358cf64673eac99324857a186bf0b514febcd4e9 (good). Which are the last good/bad commits that have been seen by `--first-parent`.

From long time bisection experience over `nixpkgs` with python packages or haskell involved, this might take a while on the hardware I have available.
