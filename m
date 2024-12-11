From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] switch-to-configuration-ng: fix clippy issues and run clippy in drv
Date: Wed, 11 Dec 2024 09:18:02 +0000
Message-ID: <363912.c2535274167@nixpkgs.nixlore.dev>
In-Reply-To: <363912@nixpkgs.nixlore.dev>
References: <363912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363912#issuecomment-2535274167
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jmbaur I fixed the test failure (there was a `!` too much in a condition after a manual clippy fix), and also changed the test to use `runTest` after noticing that it used about 40GB of memory to eval, it only uses about half of that now and evals a lot faster.
The main difference is that `runTest` makes sure that nixpkgs is instantiated only once, while before we would create a new nixpkgs instance for every specialisation (and this test has a lot of those!).
