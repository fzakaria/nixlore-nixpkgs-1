From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: Stackage LTS 22 -> 23; ghc: 9.6.6 -> 9.8.4
Date: Sun, 19 Jan 2025 18:45:53 +0000
Message-ID: <371032.c2600977300@nixpkgs.nixlore.dev>
In-Reply-To: <371032@nixpkgs.nixlore.dev>
References: <371032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371032#issuecomment-2600977300
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since hasql is at 1.8 in Stackage LTS 23 - does that mean we can only mark postgrest as broken? Any other options?

You can use `overrideScope` to create a private (global) package set modification for `postgres`. Depending on how involved the hasql stuff is, it could be relatively simple. This is, unfortunately, a minor hassle for reverse dependencies which may need to join this private scope or replicate it to avoid an inconsistent dependency closure.

> But since we rely on pkgsStatic for our releases we are blocked by #275304.

We can add a pkgsStatic/GHC 9.4 job for postgrest, btw, if that helps you to prevent additional regressions. It's a bit of a gap now, so it may require manual intervention additionally (though usually, using an older GHC than stackage is less of a problem).
