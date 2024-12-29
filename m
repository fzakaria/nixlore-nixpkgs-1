From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mim_solvers: fix build
Date: Sun, 29 Dec 2024 10:14:57 +0000
Message-ID: <365910.r2524917834@nixpkgs.nixlore.dev>
In-Reply-To: <365910@nixpkgs.nixlore.dev>
References: <365910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365910#pullrequestreview-2524917834
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

In the current state of this PR, we have:
```diff
- assert ddp1.qp_iters == ddp2.qp_iters
+ assert pytest.approx(ddp1.qp_iters) == ddp2.qp_iters
```

This is wrong: it won't fix anything.
