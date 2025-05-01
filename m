From: "konst-aa" <konst-aa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chickenPackages.chickenEggs: update
Date: Thu, 01 May 2025 18:25:58 +0000
Message-ID: <403258.r2810404943@nixpkgs.nixlore.dev>
In-Reply-To: <403258@nixpkgs.nixlore.dev>
References: <403258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403258#pullrequestreview-2810404943
X-GitHub-Login: konst-aa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Okay, it seems that version bumping `match-generics` and `r7rs` was what caused the 6 packages to break. `match-generics` messes with `dwim-sort` & therefore `brev`

`dwim-sort` freaks out when the `?` match-generics' predicate/guard doesn't work.
And `r7rs` changed its `define-library` such that the breaking packages' definitions are considered malformed. I could look individually into them later, but I think we can we skip bumping those for now. Do we have a facility to do this explicitly?
