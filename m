From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib.modules: init types checkAndMerge to allow adding 'valueMeta'
Date: Wed, 13 Aug 2025 14:31:57 +0000
Message-ID: <391544.c3184182219@nixpkgs.nixlore.dev>
In-Reply-To: <391544@nixpkgs.nixlore.dev>
References: <391544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391544#issuecomment-3184182219
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nixpkgs ci is failing there is some `unknown package` that emits a warning `buildRustPackage: `useFetchCargoVendor` is non‐optional and enabled by default as of 25.05, remove it` in `chunk 07` in the `eval` job. I don't know how to reproduce or debug this because i cannot build chunk07 locally with the same settings. I added a test commit (suspecting some lazyness breaking) and removed it again because i could not make any progress and was about to call it a day. After removing the test commit all of the sudden the CI works again.
> 
> It would be nice to figure out what cause this, because it has cost me at least 1hr and it fixed itself, when i gave up ^

This was an Eval failure on the target branch and was fixed in #433355. So you were just looking at a failure introduced and fixed elsewhere.
