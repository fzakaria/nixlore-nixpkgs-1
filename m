From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenvAdapters.useLibsFrom: consider reverting or changing the interface
Date: Wed, 24 Jan 2024 20:33:30 +0000
Message-ID: <283517.c1908870959@nixpkgs.nixlore.dev>
In-Reply-To: <283517@nixpkgs.nixlore.dev>
References: <283517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283517#issuecomment-1908870959
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are two use-cases: 1) intermittent breakages like e.g. tensorflow and openvino right now (I didn't scan for more, but historically there have been many) which are usually fixed with a bunch of includes, but it's a burden for the maintainer to find those and prepare the patches

From the process standpoint I would say that most prominent broken users should have been handled as part of the compiler update and should be a prerequisite before the merge into `staging`. Or at least a prerequisite before merging it to `master`. Perhaps there is a place to add at least `tensorflow` as a `nixpkgs-unstable` channel blocker (unless it's alreayd there)?

Otherwise it makes sense to hold back the package on a previous compiler version (if we had a mechanism for that today).

> 2) variants of packages that consistently require the older toolchain, e.g. using cuda's compiler driver.

Does `cuda` compiler target `x86_64`? Where does it differ compared to `gcc` / `libstdc++`? How the story of porting to a new compiler looks like usually?
