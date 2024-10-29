From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pnpm: 9.12.1 -> 9.12.2
Date: Tue, 29 Oct 2024 09:21:39 +0000
Message-ID: <349093.c2443671212@nixpkgs.nixlore.dev>
In-Reply-To: <349093@nixpkgs.nixlore.dev>
References: <349093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349093#issuecomment-2443671212
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like upstream changed their store format, which broke most of our FOD hashes :/

This is why `pnpm.fetchDeps` should never have been merged. Imagine thousands of packages using it and a change like this quickly becomes unsustainable.
Somebody urgently needs to write a different FOD fetcher, simiilar to the one for npm, whose hash doesn't change upon version bumps.
