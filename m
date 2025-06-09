From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helix, evil-helix: use lambdas instead of `rec` attrs
Date: Mon, 09 Jun 2025 21:34:58 +0000
Message-ID: <413862.c2957091467@nixpkgs.nixlore.dev>
In-Reply-To: <413862@nixpkgs.nixlore.dev>
References: <413862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413862#issuecomment-2957091467
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`buildRustPackage` only recently got an ability to take such lambdas alongside plain attrsets, hence the recent tendency to move Rust recipes away from `rec`. And it's easier to see where things come from (akin to flakes' `inputs.self` or another overlay convention to use `self: super:`.

Also this doesn't affect overridability or any other functionality at all, you can see that my PR causes no rebuilds (that's why `nix-review` didn't assign any of y'all).
