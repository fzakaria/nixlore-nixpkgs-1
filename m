From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: add outputCheck for llvmPackages.llvm.lib
Date: Sat, 05 Apr 2025 20:35:18 +0000
Message-ID: <396419.c2781085301@nixpkgs.nixlore.dev>
In-Reply-To: <396419@nixpkgs.nixlore.dev>
References: <396419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396419#issuecomment-2781085301
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [Eval / Summary](https://github.com/NixOS/nixpkgs/actions/runs/14285448527?pr=396419) — Package: added 0, removed 0, changed 1048, Rebuild: linux 1048, darwin 924

Hmmm.. not as expected. But that's only visual, because it still lists all extensions twice, even though they evaluate to the same derivation.

Can we avoid that somehow? We could for example not build any `postgresql_jit` or `postgresqlJitPackages` stuff on hydra. `postgresql_jit` and friends are only simple "link stuff together" derivations anyway and it would be enough to do that locally when you need them. WDYT, @ma27?
