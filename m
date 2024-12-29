From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atf: 0.21-unstable-2021-09-01 -> 0.22
Date: Sun, 29 Dec 2024 17:37:36 +0000
Message-ID: <368294.r2524984684@nixpkgs.nixlore.dev>
In-Reply-To: <368294@nixpkgs.nixlore.dev>
References: <368294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368294#pullrequestreview-2524984684
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please include a link to the release notes per the contributing guidelines. Also, please revert to 0.22 with patches to fix the failing test. The reason why this package used an unstable commit before is because a release had not been made in a while, and that is what FreeBSD was using for their build. In general, https://dont-ship.it.

From what I can tell, FreeBSD appears to be [shipping][1] ATF 0.22 with the following commit cherry-picked to fix breakage in the test suite: https://github.com/freebsd/atf/commit/b42c98612cb99fa3f52766a46203263dc1de7187. If that fixes the test failure here, I’d recommend using 0.22 with this patch.

[1]: https://cgit.freebsd.org/ports/commit/?id=85fc3312e476844596355da46ae01c740a222f38
