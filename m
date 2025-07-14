From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv: allow preserving meta fields in derivation
Date: Mon, 14 Jul 2025 19:34:00 +0000
Message-ID: <420575.c3070725753@nixpkgs.nixlore.dev>
In-Reply-To: <420575@nixpkgs.nixlore.dev>
References: <420575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420575#issuecomment-3070725753
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

People likely interested in changes to `stdenv`: @infinisil @roberth @ericson2314

My two cents: @Princemachiavelli do I understand correctly that you want this because `bombom` only reads store paths but not expressions? Because there are at least two more approaches that will achieve the original goal:
1. Change Nix to put sidecar information into store objects that doesn't affect the store path
2. Do everything at the expression level (i.e. "a package is files with metadata") and improve eval performance in Nix and type safety in Nixpkgs, as well as add tooling to make that nice.

Not saying yours is wrong, just wondering whether the trade-offs of the variants are properly explored.
