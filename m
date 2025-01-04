From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restinio: fix cross compilation
Date: Sat, 04 Jan 2025 23:29:32 +0000
Message-ID: <368300.r2530802889@nixpkgs.nixlore.dev>
In-Reply-To: <368300@nixpkgs.nixlore.dev>
References: <368300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368300#pullrequestreview-2530802889
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Now `pkgsCross.aarch64-multiplatform.restinio` from `x86_64-linux` works for me without binfmt.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 368300`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- jami
- restinio

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- restinio

darwin is likely missing `__darwinAllowLocalNetworking`, unrelated to this.
```
156/546 Test #156: Throw exception .........................................................Subprocess aborted***Exception:   0.02 sec
Filters: "Throw exception"
Randomness seeded to: 221306863
[2025-01-04 23:21:54.041] TRACE: starting server on 127.0.0.1:8086
[2025-01-04 23:21:54.041] ERROR: failed to start server on 127.0.0.1:8086: bind: Operation not permitted
libc++abi: terminating due to uncaught exception of type std::__1::system_error: bind: Operation not permitted
```

Reviewed-by: xokdvium <xokdvium@users.noreply.github.com>
