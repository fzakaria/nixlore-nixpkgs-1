From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tests.haskell: prevent unnecessary rebuilds
Date: Fri, 21 Jun 2024 02:57:08 +0000
Message-ID: <320572.c2181903736@nixpkgs.nixlore.dev>
In-Reply-To: <320572@nixpkgs.nixlore.dev>
References: <320572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320572#issuecomment-2181903736
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I'd love to learn. I _thought_ I did my due diligence (see the tests listed).

I see after investigation into the breadcrumbs you left in #321246 that the test is:

* `tests.haskell.cabalSdist.assumptionLocalHasDirectReference`

This test (along with others) were added in https://github.com/NixOS/nixpkgs/pull/174176 by @roberth.

Specifically, what I'd like to learn is:

1. What is `tests.haskell.cabalSdist.assumptionLocalHasDirectReference` actually testing? The `builtins.unsafeDiscardOutputDependency` appears to be load bearing there, and there's no documentation of that function that I can find. What's going on there?!
2. Why adding the `default.nix` file back in caused the test to pass. How is the presence or absence of the file causing Nix to have different behavior here?
