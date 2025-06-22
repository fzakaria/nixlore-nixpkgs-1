From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: assert postgresql is below v17
Date: Sun, 22 Jun 2025 15:49:23 +0000
Message-ID: <418962.c2994286555@nixpkgs.nixlore.dev>
In-Reply-To: <418962@nixpkgs.nixlore.dev>
References: <418962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418962#issuecomment-2994286555
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How about we add an assertion that the postgres version is less than 17?

Maybe such an assertion actually isn't needed because pgvecto.rs fails to build, though that error message isn't very insightful.

But I now think that setting a default postgres version in the immich service isn't a good idea as we'd have to carry that with us forever since postgres upgrades are nontrivial. I'd much rather only set a version in the test and possibly add an assertion.
