From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.postgres-websockets: fix at run-time
Date: Wed, 14 May 2025 19:12:09 +0000
Message-ID: <407098.c2881273076@nixpkgs.nixlore.dev>
In-Reply-To: <407098@nixpkgs.nixlore.dev>
References: <407098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407098#issuecomment-2881273076
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to reproduce the problem by changing the NixOS test to produce a `mode: r` token instead of `mode: rw`. The test broke before and passed after this change.

The upstream issue is https://github.com/diogob/postgres-websockets/issues/105 and is being worked on. So depending on when we'd like to merge `haskell-updates`, we can either merge this or wait for the fix.
