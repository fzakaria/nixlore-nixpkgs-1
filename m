From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mrustc: 0.10.1 -> 0.11.2
Date: Tue, 19 Aug 2025 01:19:35 +0000
Message-ID: <375039.c3198881222@nixpkgs.nixlore.dev>
In-Reply-To: <375039@nixpkgs.nixlore.dev>
References: <375039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375039#issuecomment-3198881222
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool, the bootstrap is working now. Needed to update the dont-download patch, and the bootstrap was changed upstream to use vendored openssl, which is actually convenient here as we don't need to figure out which hyper-specific old openssl version it needs to build against. Just needed to add perl so that it could run openssl's Configure script.

Still bootstrapping with 1.54, which I think is OK for now because it's more of a regression test for the bootstrapping proof-of-concept. Can always look into bumping it up to 1.74+ if/when we want to start using this in-tree for our rustc bootstrapping chain.
