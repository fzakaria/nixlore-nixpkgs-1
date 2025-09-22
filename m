From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: add git signature verification
Date: Mon, 22 Sep 2025 20:05:43 +0000
Message-ID: <330457.c3321283944@nixpkgs.nixlore.dev>
In-Reply-To: <330457@nixpkgs.nixlore.dev>
References: <330457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330457#issuecomment-3321283944
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding `nativeBuildInputs` ([#330457 (comment)](https://github.com/NixOS/nixpkgs/pull/330457#discussion_r1826883649)) I still don't understand how they can be used to fetch the respective tag _after_ fetching (and removing of tags) but _before_ making `.git` (semi-)deterministic. @philiptaron could you spell it out for me a little further, then I'm happy to implement something cleaner.

Possibly @philiptaron has something cunning that I'm not aware of, but I think the `NIX_PREFETCH_GIT_CHECKOUT_HOOK` is the only viable approach right now. Per [my comment in 8567](https://github.com/NixOS/nixpkgs/issues/8567#issuecomment-3080011802), I have grand plans to make that hook more accessible and usable, but I have _far_ more plans than I do time to enact them ><
