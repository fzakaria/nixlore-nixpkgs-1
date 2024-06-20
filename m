From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tests.haskell: prevent unnecessary rebuilds
Date: Thu, 20 Jun 2024 12:23:40 +0000
Message-ID: <320572.c2180540909@nixpkgs.nixlore.dev>
In-Reply-To: <320572@nixpkgs.nixlore.dev>
References: <320572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320572#issuecomment-2180540909
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change breaks the resulting tests, namely the assumption tests. Revert at #321246.

Serves to illustrate that a) all changes should be tested properly even if it appears that making them couldn't possibly break anything (I admit, in this case it is a little surprising, but ofborg correctly reports the other tests as changed!) and b) grepping for `src = ./.` is not enough, as the `./local` path would also contain `generated.nix`. This is maybe a useful hint for work on #301014 that all local paths in nixpkgs will eventually need to be checked.
