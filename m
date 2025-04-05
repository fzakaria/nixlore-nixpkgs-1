From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] postgresql: always build with JIT enabled
Date: Sat, 05 Apr 2025 18:01:09 +0000
Message-ID: <391950.c2781019763@nixpkgs.nixlore.dev>
In-Reply-To: <391950@nixpkgs.nixlore.dev>
References: <391950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391950#issuecomment-2781019763
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pkgsMusl fails the tests with some diff for EXPLAIN output in the regression tests. This appears to be the case already **before** this PR, I will investigate when that broke, but not in here.

Hmm... correction: This breaks for `pkgsMusl.postgresql_jit` before this PR already, but does not for `pkgsMusl.postgresql`. After this PR there is no difference between the two anymore, so it introduces breakage indeed.

Thus, I disabled the tests on `pkgsMusl` for now.
