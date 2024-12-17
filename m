From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.aarch64-multiplatform.python312Packages.psycopg
Date: Tue, 17 Dec 2024 23:09:01 +0000
Message-ID: <366014.c2549847883@nixpkgs.nixlore.dev>
In-Reply-To: <366014@nixpkgs.nixlore.dev>
References: <366014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366014#issuecomment-2549847883
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why doesn't pytestCheckPhase have -x (stop after first failure)? Should it?

No. We want to know all test failures and not abort at the first one and then abort the on the next one in the next build.

> Not sure if this matters, but I am on an x86_64-linux host, cross-compiling for aarch64-linux.

Is your machine under heavy load? Maybe psycopg is tripping some timeouts in their test suite which are then triggered.

---

I don't think this is a packaging issue, more with your machine being under to much load or an upstream issue.
