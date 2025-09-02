From: "flandweber" <flandweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: add git signature verification
Date: Tue, 02 Sep 2025 20:29:38 +0000
Message-ID: <330457.c3246696837@nixpkgs.nixlore.dev>
In-Reply-To: <330457@nixpkgs.nixlore.dev>
References: <330457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330457#issuecomment-3246696837
X-GitHub-Login: flandweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing that came up during redrafting of this pr was key expiry, which is why I added a mechanism so that gpg signatures are checked at the creation time of the corresponding commit. For tags it would be nicer to check their signature on tag creation time, but I didn't figure out how to extract that yet.

Other than that the current state is a redraft of the work from a year ago.

Regarding `nativeBuildInputs` (https://github.com/NixOS/nixpkgs/pull/330457#discussion_r1826883649) I still don't understand how they can be used to fetch the respective tag _after_ fetching (and removing of tags) but _before_ making `.git` (semi-)deterministic. @philiptaron could you spell it out for me a little further, then I'm happy to implement something cleaner.

I'll add a proper commit message when we get closer to landing.
