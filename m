From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: remove __attrsFailEvaluation, buildHaskellPackages, and generateOptparseApplicativeCompletions special cases
Date: Sun, 07 Jul 2024 09:06:50 +0000
Message-ID: <324691.c2212379296@nixpkgs.nixlore.dev>
In-Reply-To: <324691@nixpkgs.nixlore.dev>
References: <324691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324691#issuecomment-2212379296
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is all new to me, but I read up on it a bit. My impression is, that setting `__attrsFailEvaluation` is more or less equivalent to adding that attribute name to `excluded-attrnames-at-any-depth`. However am-joseph seemed to be mostly concerend about eval speed and adding attrnames to `excluded-attrnames-at-any-depth` must be `O(nixpkgs)`.

For `buildHaskellPackages` it seems that putting it in `excluded-attrnames-at-any-depth` might be prudent, but why then keep the `__attrsFailEvaluation`?

For the optparse wrapper, your last snippet seems to suggest we can get away without disabling its eval at all?
