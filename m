From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodejs_22: 22.4.1 -> 22.5.1
Date: Sun, 21 Jul 2024 01:48:50 +0000
Message-ID: <327967.c2241376839@nixpkgs.nixlore.dev>
In-Reply-To: <327967@nixpkgs.nixlore.dev>
References: <327967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327967#issuecomment-2241376839
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Why `staging`?

I can’t speak for this particular PR, but I’d target staging for Node.js because changes usually cause mass rebuilds and we’ve seen some inconsistent master ↔ staging merges before (e.g. https://github.com/NixOS/nixpkgs/pull/325844#issuecomment-2229089635).

For example, if we run `nixfmt` on Node.js package with some minor manual cleanup on top of that, by this policy these changes should target `master` branch since there would be zero rebuilds. If, at the same time, `staging` branch contains other changes (e.g. another unrelated or possibly overlapping refactor), merging would require human intervention.

That is, since most of the Node.js package development happens on `staging` branch, I think targeting it for *all* changes reduces the likelihood of regressions and conflicts for staging merges. Changes take a bit longer to reach `unstable` release channel, but otherwise I’m not aware of any other issues with this approach.
