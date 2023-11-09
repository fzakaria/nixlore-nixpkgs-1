From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make `setBuildTargets` work in more cases
Date: Thu, 09 Nov 2023 00:53:09 +0000
Message-ID: <265925.c1802993845@nixpkgs.nixlore.dev>
In-Reply-To: <265925@nixpkgs.nixlore.dev>
References: <265925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265925#issuecomment-1802993845
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It feels like @sternenseemann and @Fresheyeball want two different functions:

- @sternenseemann wants a function that's only job is to set the Haskell generic builder `buildTarget` option.  This is how the `setBuildTargets` function currently works in `master`.  This also matches how many of the other functions work in `pkgs/development/haskell-modules/lib/compose.nix`.

- @Fresheyeball wants a function that that is able to say, "build _only_ these targets (and absolutely nothing else)".  This is how the `setBuildTargets` function appears to work in this PR.

I think both of these are valid use-cases.  

@sternenseemann How would you feel about adding a new function, similar to what @Fresheyeball is proposing in this PR (called something like `setOnlyBuildTargets`)?
