From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules: make `apply` mergeable
Date: Thu, 04 Apr 2024 09:09:09 +0000
Message-ID: <301472.c2036613474@nixpkgs.nixlore.dev>
In-Reply-To: <301472@nixpkgs.nixlore.dev>
References: <301472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301472#issuecomment-2036613474
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The use case would be to patch an existing package while not breaking other patches. In that case, the users would not depend on module application order.

> what use case

Some examples in `haskell.lib` are
- `doCheck` and `dontCheck`, in which case the last one wins
- `buildFromSdist`, creates a copy of the package, modifies it, and uses it as the `src`. The state of the copy depends on the order; only preceding operations are included.
