From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Remove top level `with lib;` and `with import ...` in `pkgs/top-level/`
Date: Mon, 11 Mar 2024 21:11:05 +0000
Message-ID: <293835.r1929303310@nixpkgs.nixlore.dev>
In-Reply-To: <293835@nixpkgs.nixlore.dev>
References: <293835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293835#pullrequestreview-1929303310
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good except for that one thing.

Although I'd like to add for consideration, that locally qualified calls to `lib` have a crucial advantage over `let ... inherit`: they scale better because they don't require updates in two locations. If you remove the last instance of a name or add a new one, you have to go up and update the `let ... inherit` block. Unqualified calls make the code more concise, but brevity doesn't always improve readability. For instance, I'd strongly advise against unconditional eta-reduction because in my experience that adds cognitive overhead when reading code.

Removing top-of-file `with` is definitely an improvement to readability, regardless what it's replaced by, but we should at least ask around before doing wholesale changes. In particular I'd like to have @infinisil's and @roberth's opinion on this.

Reviewed-by: fricklerhandwerk <fricklerhandwerk@users.noreply.github.com>
