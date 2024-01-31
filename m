From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: prevent runtime references via __FILE__ but in a reversible manner
Date: Wed, 31 Jan 2024 12:25:40 +0000
Message-ID: <279455.c1919007478@nixpkgs.nixlore.dev>
In-Reply-To: <279455@nixpkgs.nixlore.dev>
References: <279455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279455#issuecomment-1919007478
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nixpkgs`' `gcovr` would probably need to apply the same reversion mechanism to resolve back to filenames (or optionally it could be fixed to not crash on non-existent files by producing limited coverage details only for resolved sources).

Ok but is that a correct approach? Shouldn't there be rather a patch that reverts it directly for the `gcno` files? To support this you would need not only change in gcovr but also in lcov and those are only tools I know about, but might not be everything.
